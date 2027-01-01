import SwiftUI
import PencilKit

enum DrawingTool: String, CaseIterable {
    case pencil = "Pencil", pen = "Pen", marker = "Marker", crayon = "Crayon", fill = "Fill", eraser = "Eraser"
    var icon: String {
        switch self {
        case .pencil: "pencil"
        case .pen: "pencil.tip"
        case .marker: "highlighter"
        case .crayon: "scribble.variable"
        case .fill: "drop.fill"
        case .eraser: "eraser.fill"
        }
    }
}

// Keep one canvas and one history across changes to the lesson, guide and layout.
final class DrawingSurface: PKCanvasView {
    let history = UndoManager()
    override var undoManager: UndoManager? { history }
}

@MainActor final class DrawingSession: NSObject, ObservableObject, PKCanvasViewDelegate {
    @Published var artwork: Artwork
    @Published var tool: DrawingTool { didSet { applyTool() } }
    @Published var color: Int { didSet { applyTool() } }
    @Published var thickness: Double = 0.26 { didSet { applyTool() } }
    @Published private(set) var version = 0
    @Published private(set) var canUndo = false
    @Published private(set) var canRedo = false
    let surface = DrawingSurface()
    private var lastSave = 0
    private(set) var readError = false

    init(_ initial: Artwork) {
        artwork = initial
        tool = initial.activity == .coloring ? .fill : .pencil
        color = initial.activity == .coloring ? initial.design?.palette.first ?? outline : outline
        super.init()
        surface.backgroundColor = .clear
        surface.isOpaque = false
        surface.overrideUserInterfaceStyle = .light
        surface.drawingPolicy = .anyInput
        surface.isScrollEnabled = false
        surface.bounces = false
        surface.bounds = CGRect(origin: .zero, size: initial.size)
        surface.contentSize = initial.size
        surface.accessibilityIdentifier = "drawingSurface"
        if let data = initial.ink {
            do { surface.drawing = try PKDrawing(data: data) }
            catch { readError = true }
        }
        surface.delegate = self
        applyTool()
    }

    var hasMarks: Bool { !surface.drawing.strokes.isEmpty || !artwork.fills.isEmpty }

    var palette: [Int] {
        [outline] + (artwork.design?.palette ?? [0xFF526C, 0xFF983A, 0xFFD43F, 0x35BF86, 0x4184FF, 0xA163F6]) + [snow]
    }

    func chooseColor(_ rgb: Int) {
        if tool == .eraser { tool = artwork.activity == .coloring ? .fill : .pencil }
        color = rgb
    }

    private func applyTool() {
        func width(in range: ClosedRange<CGFloat>) -> CGFloat {
            range.lowerBound + (range.upperBound - range.lowerBound) * thickness
        }
        let ink: PKInkingTool.InkType
        switch tool {
        case .pencil: ink = .pencil
        case .pen: ink = .pen
        case .marker: ink = .marker
        case .crayon: ink = .crayon
        case .eraser:
            surface.tool = PKEraserTool(.fixedWidthBitmap, width: width(in: PKEraserTool.EraserType.fixedWidthBitmap.validWidthRange))
            return
        case .fill: return
        }
        surface.tool = PKInkingTool(ink, color: UIColor(Color(rgb: color)), width: width(in: ink.validWidthRange))
    }

    // Pencil pressure can arrive after pen-up. Wait for the committed drawing
    // before leaving, but don't block on a cancelled stroke or an empty erase.
    private var waitingForInk = false

    private(set) var usingTool = false

    func canvasViewDidBeginUsingTool(_ canvasView: PKCanvasView) {
        usingTool = true
        waitingForInk = true
    }

    func canvasViewDidEndUsingTool(_ canvasView: PKCanvasView) { usingTool = false }

    func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
        waitingForInk = false
        changed()
    }

    func settleInk() async {
        for _ in 0..<20 where waitingForInk {
            try? await Task.sleep(for: .milliseconds(16))
        }
        if waitingForInk { waitingForInk = false; changed() }
    }

    private func changed() {
        version += 1
        // PencilKit finalizes undo groups at the end of the current event.
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            canUndo = surface.history.canUndo
            canRedo = surface.history.canRedo
        }
    }

    func move(to step: Int) {
        artwork.step = step
        artwork.finished = false
        changed()
    }

    func chooseSheet(_ sheet: SheetStyle) {
        artwork.sheet = sheet
        changed()
    }

    // Preserve the tool settings across pages, never the undo stack. Decode
    // first so a damaged destination cannot replace the open drawing.
    func turn(to page: Artwork) throws {
        let ink = try page.ink.map { try PKDrawing(data: $0) } ?? PKDrawing()
        artwork = page
        surface.drawing = ink
        surface.history.removeAllActions()
        changed()
    }

    func setPaper(_ enabled: Bool) {
        artwork.onPaper = enabled
        changed()
    }

    func finish() {
        artwork.finished = true
        changed()
    }

    func paint(at point: CGPoint) {
        guard let region = artwork.design?.region(at: point) else { return }
        var fills = artwork.fills
        fills[region] = color == snow ? nil : color
        guard fills != artwork.fills else { return }
        replaceFills(fills)
    }

    private func replaceFills(_ newValue: [Int: Int]) {
        let old = artwork.fills
        surface.history.registerUndo(withTarget: self) { $0.replaceFills(old) }
        artwork.fills = newValue
        changed()
    }

    func clear() {
        if !artwork.fills.isEmpty { replaceFills([:]) }
        if !surface.drawing.strokes.isEmpty { replaceInk(PKDrawing()) }
    }

    private func replaceInk(_ drawing: PKDrawing) {
        let prior = surface.drawing
        surface.history.registerUndo(withTarget: self) { $0.replaceInk(prior) }
        surface.drawing = drawing
        changed()
    }

    func snapshot() -> Artwork {
        var copy = artwork
        copy.modified = Date()
        copy.ink = surface.drawing.strokes.isEmpty ? nil : surface.drawing.dataRepresentation()
        return copy
    }

    func save(to book: Sketchbook) throws {
        guard !readError else { return }
        let saved = book.works.contains { $0.id == artwork.id }
        guard version != lastSave || (artwork.pageNumber != nil && !saved) else { return }
        let copy = snapshot()
        if copy.hasProgress || saved {
            try book.save(copy)
        }
        lastSave = version
    }
}

// PencilKit operates in a fixed document coordinate system. Resize its host,
// never the stored points, so rotating or reopening cannot shift a tracing.
struct InkLayer: UIViewRepresentable {
    let surface: DrawingSurface
    func makeUIView(context: Context) -> Holder {
        let holder = Holder()
        holder.addSubview(surface)
        return holder
    }
    func updateUIView(_ uiView: Holder, context: Context) {}

    final class Holder: UIView {
        override func layoutSubviews() {
            super.layoutSubviews()
            guard let view = subviews.first, bounds.width > 0 else { return }
            let scale = bounds.width / view.bounds.width
            view.transform = CGAffineTransform(scaleX: scale, y: scale)
            view.center = CGPoint(x: bounds.midX, y: bounds.midY)
        }
    }
}
