import SwiftUI
import PencilKit

struct Artwork: Codable, Identifiable {
    enum Activity: String, Codable { case free, lesson, coloring }

    var id = UUID()
    let activity: Activity
    var designID: String?
    var modified = Date()
    var step = 1
    var finished = false
    var onPaper: Bool?
    var sheet: SheetStyle?
    var pageNumber: Int?
    var fills: [Int: Int] = [:]
    var ink: Data?

    var design: Design? { designID.flatMap { Design.byID[$0] } }
    var title: String { design?.title ?? (pageNumber == nil ? "Free draw" : "Notebook") }
    var size: CGSize { CGSize(width: 900, height: activity == .free ? 1200 : 900) }
    var hasArt: Bool { ink != nil || !fills.isEmpty }
    var hasProgress: Bool { hasArt || step > 1 || finished || pageNumber != nil }

    mutating func validate() -> Bool {
        if let pageNumber {
            guard activity == .free, pageNumber > 0, pageNumber < Int.max else { return false }
        }
        guard activity != .free else { return designID == nil }
        guard let design, !design.steps.isEmpty else { return false }
        step = min(max(1, step), design.steps.count)
        return true
    }

    // Only the child's marks and a coloring page belong in a saved image.
    // The lesson guide, animation and editor chrome are never exported.
    @MainActor func picture(width: CGFloat) -> UIImage? {
        let bounds = CGRect(origin: .zero, size: size)
        let strokes = ink.flatMap { try? PKDrawing(data: $0) }?.image(from: bounds, scale: width / size.width)
        let content = ZStack {
            Color.white
            if let sheet { NotebookSheet(style: sheet) }
            if activity == .coloring, let design { Illustration(design: design, mode: .coloring(fills)) }
            if let strokes { Image(uiImage: strokes).resizable() }
            if activity == .coloring, let design { Illustration(design: design, mode: .outlines) }
        }
        .frame(width: size.width, height: size.height)
        let renderer = ImageRenderer(content: content)
        renderer.scale = width / size.width
        return renderer.uiImage
    }
}

@MainActor final class Sketchbook: ObservableObject {
    @Published var works: [Artwork] = []
    @Published var editing: Artwork?
    @Published var favorites: Set<String> {
        didSet { UserDefaults.standard.set(Array(favorites), forKey: "favoriteDesigns") }
    }
    @Published var tab = StudioTab.home {
        didSet { showFavorites = false }
    }
    @Published var showFavorites = false
    private let directory = URL.documentsDirectory.appending(path: "Sketchbook", directoryHint: .isDirectory)

    init() {
        favorites = Set(UserDefaults.standard.stringArray(forKey: "favoriteDesigns") ?? [])
        let files = (try? FileManager.default.contentsOfDirectory(at: directory, includingPropertiesForKeys: nil)) ?? []
        works = files.filter { $0.pathExtension == "isa" }.compactMap { url in
            guard let data = try? Data(contentsOf: url),
                  var work = try? PropertyListDecoder().decode(Artwork.self, from: data),
                  work.validate() else { return nil }
            return work
        }.sorted { $0.modified > $1.modified }
    }

    func start(_ activity: Artwork.Activity, _ design: Design? = nil, onPaper: Bool = false) {
        editing = Artwork(activity: activity, designID: design?.id, onPaper: activity == .lesson ? onPaper : nil)
    }

    func openNotebook() {
        editing = works.first { $0.pageNumber != nil } ?? Artwork(activity: .free, sheet: .ruled, pageNumber: 1)
    }

    var pages: [Artwork] {
        works.filter { $0.pageNumber != nil }.sorted { ($0.pageNumber ?? 0) < ($1.pageNumber ?? 0) }
    }

    private func url(_ id: UUID) -> URL { directory.appending(path: "\(id).isa") }

    func save(_ work: Artwork) throws {
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        try PropertyListEncoder().encode(work).write(to: url(work.id), options: .atomic)
        works.removeAll { $0.id == work.id }
        works.insert(work, at: 0)
    }

    func delete(_ work: Artwork) throws {
        try FileManager.default.removeItem(at: url(work.id))
        works.removeAll { $0.id == work.id }
    }
}
