import SwiftUI

struct Editor: View {
    @EnvironmentObject private var book: Sketchbook
    @Environment(\.locale) private var lang
    @State private var focus = PaperFocus()
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var session: DrawingSession
    @State private var paper: Bool
    @State private var showSteps: Bool
    @State private var guide = true
    @State private var replay = 0
    @State private var example = false
    @State private var celebrate = false
    @State private var confirmClear = false
    @State private var error: String?
    @State private var share: SharedItem?
    @State private var leavingPage = false

    init(artwork: Artwork) {
        _session = StateObject(wrappedValue: DrawingSession(artwork))
        let paperLesson = artwork.activity == .lesson && (artwork.onPaper == true || (artwork.finished && !artwork.hasArt))
        _paper = State(initialValue: paperLesson)
        _showSteps = State(initialValue: !artwork.finished || paperLesson)
    }

    private var work: Artwork { session.artwork }
    private var lesson: Design? { work.activity == .lesson && showSteps ? work.design : nil }

    var body: some View {
        GeometryReader { geo in
            VStack(spacing: 5) {
                header
                if geo.size.width > geo.size.height * 1.15 {
                    HStack(spacing: 16) {
                        drawing
                        ScrollView {
                            VStack(spacing: 10) { instructions; controls }
                        }.frame(width: min(460, geo.size.width * 0.48))
                    }
                } else {
                    VStack(spacing: geo.size.height < 670 ? 4 : 10) {
                        instructions
                        drawing
                        controls
                    }
                }
            }
            .padding(.horizontal, 12).padding(.bottom, 6)
            .frame(maxWidth: 1050, maxHeight: .infinity, alignment: .top)
            .frame(maxWidth: .infinity)
        }
        .background(Color.studio.ignoresSafeArea())
        .foregroundStyle(.white).buttonStyle(Press())
        .interactiveDismissDisabled()
        .allowsHitTesting(!leavingPage)
        .task(id: session.version) {
            do { try await Task.sleep(for: .milliseconds(650)) } catch { return }
            save()
        }
        .onChange(of: paper) { _, enabled in session.setPaper(enabled) }
        .onChange(of: scenePhase) { _, phase in if phase != .active { save() } }
        .onAppear {
            if session.readError { error = lang.tr("This drawing couldn’t be opened. Your saved copy hasn’t changed.") }
        }
        .sheet(isPresented: $example) { if let design = work.design { colorExample(design) } }
        .sheet(isPresented: $celebrate) { celebration }
        .sheet(item: $share) { item in ActivitySheet(item: item.item) }
        .alert(lang.tr("Clear your drawing?"), isPresented: $confirmClear) {
            Button(lang.tr("Clear"), role: .destructive) { session.clear() }
            Button(lang.tr("Cancel"), role: .cancel) {}
        } message: { Text(lang.tr("This removes your marks and colors, not the guide.")) }
        .alert(lang.tr("Sketchbook"), isPresented: Binding(get: { error != nil }, set: { if !$0 { error = nil } })) {
            Button(lang.tr("OK")) { if session.readError { dismiss() } }
        } message: { Text(error ?? "") }
    }

    private var header: some View {
        HStack(spacing: 10) {
            Button { close() } label: { CircleIcon(symbol: "chevron.left", size: 39).frame(width: 44, height: 44) }
                .accessibilityLabel(lang.tr("Save and go back"))
            VStack(alignment: .leading, spacing: 1) {
                let title = lang.tr(work.title)
                Text(title).font(.label(title.count > 16 ? 18 : 23, .bold))
                    .lineLimit(2).minimumScaleFactor(0.75)
                if let artist = work.design?.artist {
                    Text(lang.tr("After %@", artist)).font(.label(12)).foregroundStyle(Color.muted).lineLimit(1).minimumScaleFactor(0.8)
                }
            }
            Spacer(minLength: 0)
            if work.activity == .free { sheetMenu }
            if work.design != nil {
                Button { example = true } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "photo")
                        Text(lang.tr("Example"))
                    }.font(.label(14)).foregroundStyle(Color.action).frame(height: 44)
                }.accessibilityLabel(lang.tr("Color example"))
            }
            Menu {
                if !showSteps && work.activity == .lesson {
                    Button(lang.tr("Show lesson steps"), systemImage: "book") { showSteps = true; guide = true }
                }
                if !paper {
                    Button(lang.tr("Share drawing"), systemImage: "square.and.arrow.up") {
                        Task {
                            await session.settleInk()
                            if let picture = session.snapshot().picture(width: 1800) { share = SharedItem(item: picture) }
                        }
                    }.disabled(!session.hasMarks && work.activity != .coloring)
                }
                if let design = work.design {
                    Button(lang.tr("Printable worksheet"), systemImage: "printer") {
                        do { share = SharedItem(item: try Worksheet.pdf(for: design, coloring: work.activity == .coloring, locale: lang)) }
                        catch { self.error = lang.tr("Couldn’t create the worksheet. Check the available space and try again.") }
                    }
                }
                if !paper {
                    Button(lang.tr("Clear drawing"), systemImage: "trash", role: .destructive) { confirmClear = true }
                }
            } label: { CircleIcon(symbol: "ellipsis", size: 39).frame(width: 44, height: 44) }
            .accessibilityLabel(lang.tr("Drawing options"))
        }.frame(height: 48)
    }

    private var sheetMenu: some View {
        Menu {
            ForEach(SheetStyle.allCases, id: \.self) { style in
                Button {
                    session.chooseSheet(style)
                } label: {
                    Label(lang.tr(style.rawValue), systemImage: (work.sheet ?? .blank) == style ? "checkmark" : style.symbol)
                }
            }
        } label: {
            Label(lang.tr("Paper"), systemImage: (work.sheet ?? .blank).symbol)
                .font(.label(14)).foregroundStyle(Color.action).frame(height: 44)
        }.accessibilityLabel(lang.tr("Paper style"))
    }

    private func pageControls(_ page: Int) -> some View {
        let pages = book.pages
        let before = pages.last { ($0.pageNumber ?? 0) < page }
        let after = pages.first { ($0.pageNumber ?? 0) > page }
        return HStack(spacing: 10) {
            Button { if let before { turn(to: before) } } label: {
                CircleIcon(symbol: "chevron.left").opacity(before == nil ? 0.4 : 1)
            }.disabled(before == nil).accessibilityLabel(lang.tr("Previous page"))
            Text(lang.tr("Page %d", page)).font(.label(16, .bold)).monospacedDigit()
            Button { if let after { turn(to: after) } } label: {
                CircleIcon(symbol: "chevron.right").opacity(after == nil ? 0.4 : 1)
            }.disabled(after == nil).accessibilityLabel(lang.tr("Next page"))
            Spacer(minLength: 0)
            Button { turn(to: nil) } label: {
                Label(lang.tr("New page"), systemImage: "plus")
                    .font(.label(15, .bold)).foregroundStyle(Color.action).frame(height: 44)
            }
        }
        .lineLimit(1).minimumScaleFactor(0.78).frame(maxWidth: 590)
    }

    private func turn(to page: Artwork?) {
        afterSaving {
            let next = page ?? Artwork(activity: .free, sheet: work.sheet, pageNumber: (book.pages.last?.pageNumber ?? 0) + 1)
            do {
                try session.turn(to: next)
                save()
            } catch { self.error = lang.tr("Couldn’t open this page.") }
        }
    }

    @ViewBuilder private var instructions: some View {
        if let lesson {
            VStack(alignment: .leading, spacing: 5) {
                HStack(spacing: 7) {
                    Text(lang.tr("Step %d of %d", work.step, lesson.steps.count)).font(.label(15, .heavy)).foregroundStyle(Color.action)
                    Spacer(minLength: 0)
                    Picker(lang.tr("Where to draw"), selection: $paper) {
                        Text(lang.tr("Draw here")).tag(false)
                        Text(lang.tr("On paper")).tag(true)
                    }.pickerStyle(.segmented).frame(maxWidth: 210)
                }
                if paper {
                    Text(lang.tr("Copy the blue lines. Pinch to zoom and drag to explore."))
                        .font(.label(13)).foregroundStyle(Color(rgb: 0xA9C6FF)).fixedSize(horizontal: false, vertical: true)
                }
                HStack(spacing: 8) {
                    Text(lang.tr(lesson.steps[work.step - 1]))
                        .font(.label(16)).lineLimit(3).minimumScaleFactor(0.78)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Button { guide = true; replay += 1 } label: {
                        Image(systemName: "arrow.clockwise").font(.label(18)).foregroundStyle(Color.action)
                            .frame(width: 44, height: 44).contentShape(Rectangle())
                    }.accessibilityLabel(lang.tr("Replay step"))
                }
            }
            .padding(.horizontal, 6).frame(maxWidth: 660)
        }
    }

    private var drawing: some View {
        Color.white
            .aspectRatio(work.size.width / work.size.height, contentMode: .fit)
            .overlay {
                if let lesson, guide || paper {
                    let layer = LessonGuide(design: lesson, step: work.step, paper: paper, replay: replay)
                    if paper {
                        layer.modifier(PaperDetail(focus: $focus))
                            .accessibilityElement(children: .ignore)
                            .accessibilityLabel(lang.tr(lesson.title))
                            .accessibilityIdentifier("paperGuide")
                    } else { layer }
                } else if work.activity == .coloring, let design = work.design {
                    Illustration(design: design, mode: .coloring(work.fills))
                } else if let sheet = work.sheet {
                    NotebookSheet(style: sheet)
                }
            }
            .overlay {
                InkLayer(surface: session.surface)
                    .opacity(paper ? 0 : 1)
                    .allowsHitTesting(!paper && session.tool != .fill)
            }
            .overlay {
                if work.activity == .coloring, let design = work.design {
                    Illustration(design: design, mode: .outlines).allowsHitTesting(false)
                    if session.tool == .fill {
                        GeometryReader { geo in
                            Color.clear.contentShape(Rectangle()).onTapGesture { location in
                                let factor = 320 / geo.size.width
                                session.paint(at: CGPoint(x: location.x * factor, y: location.y * factor))
                            }.accessibilityElement().accessibilityLabel(lang.tr("Coloring page")).accessibilityIdentifier("fillSurface")
                        }
                    }
                }
            }
            .clipped()
            .overlay(Rectangle().strokeBorder(Color.rule, lineWidth: 1).allowsHitTesting(false))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .layoutPriority(-1)
    }

    @ViewBuilder private var controls: some View {
        if let page = work.pageNumber { pageControls(page) }
        if let lesson {
            if paper {
                HStack(spacing: 6) {
                    ForEach(1...lesson.steps.count, id: \.self) { step in
                        Button {
                            if step != work.step { session.move(to: step) }
                        } label: {
                            Illustration(design: lesson, mode: .guide(step: step, paper: true))
                                .padding(3).frame(maxWidth: .infinity, minHeight: 44, maxHeight: 78)
                                .background(.white, in: RoundedRectangle(cornerRadius: 11))
                                .overlay(RoundedRectangle(cornerRadius: 11).strokeBorder(step == work.step ? Color.action : Color.rule, lineWidth: 2))
                        }
                        .accessibilityLabel(lang.tr("Jump to step %d", step))
                        .accessibilityAddTraits(step == work.step ? .isSelected : [])
                    }
                }.frame(maxWidth: 590)
            }
            HStack(spacing: 8) {
                Button { session.move(to: work.step - 1) } label: {
                    CircleIcon(symbol: "chevron.left").opacity(work.step == 1 ? 0.35 : 1)
                }.disabled(work.step == 1).accessibilityLabel(lang.tr("Previous step"))
                Spacer(minLength: 0)
                if !paper {
                    Button { guide.toggle() } label: {
                        Label(lang.tr(guide ? "Hide guide" : "Show guide"), systemImage: guide ? "eye.slash" : "eye")
                            .font(.label(14)).frame(height: 44)
                    }
                } else {
                    PaperMagnifier(focus: $focus)
                }
                Spacer(minLength: 0)
                let last = work.step == lesson.steps.count
                Button {
                    if last { celebrate = true } else { session.move(to: work.step + 1) }
                } label: {
                    HStack(spacing: 6) {
                        Text(lang.tr(last ? "Finish" : "Next"))
                        Image(systemName: last ? "checkmark" : "arrow.right")
                    }.font(.label(16)).padding(.horizontal, 19).frame(height: 44)
                        .foregroundStyle(Color.ink).background(Color.action, in: RoundedRectangle(cornerRadius: 12))
                }.accessibilityLabel(lang.tr(last ? "Finish" : "Next step"))
            }
            .lineLimit(1).minimumScaleFactor(0.72).frame(maxWidth: 590)
        }
        if !paper { Toolbox(session: session) }
    }

    private func colorExample(_ design: Design) -> some View {
        VStack(spacing: 12) {
            if let artist = design.artist {
                Text(lang.tr("After %@", artist)).font(.label(15))
            }
            Text(lang.tr("Try these colors")).font(.label(26, .bold))
            Illustration(design: design).padding(10)
                .background(Color(rgb: design.paper), in: RoundedRectangle(cornerRadius: 14))
            HStack(spacing: 9) {
                ForEach(design.palette, id: \.self) { rgb in
                    Button { session.chooseColor(rgb); example = false } label: {
                        Circle().fill(Color(rgb: rgb)).frame(maxWidth: 44, maxHeight: 44)
                    }.accessibilityLabel(UIColor(Color(rgb: rgb)).accessibilityName)
                }
            }
            Button(lang.tr(work.activity == .coloring ? "Back to coloring" : "Back to drawing")) { example = false }.font(.label(17)).frame(height: 44)
        }
        .padding(22).presentationDetents([.medium, .large]).presentationDragIndicator(.visible)
    }

    private var celebration: some View {
        VStack(spacing: 14) {
            if !paper, session.hasMarks, let picture = session.snapshot().picture(width: 520) {
                Image(uiImage: picture).resizable().scaledToFit().clipShape(RoundedRectangle(cornerRadius: 12))
            } else if let design = work.design {
                Illustration(design: design).padding(5)
                    .background(Color(rgb: design.paper), in: RoundedRectangle(cornerRadius: 12))
            }
            Text(lang.tr("Lesson complete")).font(.label(27, .bold))
            Text(lang.tr("Try a remix: change the colors or sketch your own background."))
                .font(.label(17, .medium)).multilineTextAlignment(.center)
            Button(lang.tr("Keep drawing without the guide")) {
                session.finish()
                showSteps = false
                paper = false
                celebrate = false
            }.font(.label(16)).lineLimit(1).minimumScaleFactor(0.8).padding(.horizontal, 18).frame(height: 48)
                .foregroundStyle(Color.ink).background(Color.action, in: RoundedRectangle(cornerRadius: 12))
            Button(lang.tr("Save to My art")) {
                session.finish()
                celebrate = false
                close(toGallery: true)
            }.font(.label(16)).frame(height: 44)
        }
        .padding(20).presentationDetents([.medium, .large]).presentationDragIndicator(.visible)
    }

    @discardableResult private func save() -> Bool {
        do { try session.save(to: book); return true }
        catch { self.error = lang.tr("Couldn’t save. Check the available space on this device and try again."); return false }
    }

    // Serialize page turns and exits, including the time PencilKit takes to
    // deliver the last stroke. A second touch must not move an active stroke.
    private func afterSaving(_ action: @escaping () -> Void) {
        guard !leavingPage, !session.usingTool else { return }
        leavingPage = true
        Task {
            defer { leavingPage = false }
            await session.settleInk()
            if !session.usingTool, save() { action() }
        }
    }

    private func close(toGallery: Bool = false) {
        afterSaving {
            if toGallery { book.tab = .art }
            dismiss()
        }
    }
}

private struct LessonGuide: View {
    let design: Design
    let step: Int
    let paper: Bool
    let replay: Int
    @Environment(\.accessibilityReduceMotion) private var reducedMotion
    @State private var progress = 1.0

    var body: some View {
        Illustration(design: design, mode: .guide(step: step, paper: paper, progress: progress))
            .task(id: [step, replay]) {
                if reducedMotion { progress = 1; return }
                for frame in 1...32 {
                    progress = Double(frame) / 32
                    do { try await Task.sleep(for: .milliseconds(32)) } catch { return }
                }
            }
    }
}
