import SwiftUI

struct MyArt: View {
    @Environment(\.locale) private var lang
    @EnvironmentObject private var book: Sketchbook
    @State private var deleteCandidate: Artwork?
    @State private var deleteError = false
    let columns: Int

    var body: some View {
        if book.works.isEmpty {
            VStack(spacing: 16) {
                Image(systemName: "square.and.pencil").font(.system(size: 54, weight: .medium)).foregroundStyle(Color.action)
                Text(lang.tr("Your sketchbook is ready")).multilineTextAlignment(.center).font(.label(25, .bold))
                Text(lang.tr("Drawings and lessons you start will appear here."))
                    .foregroundStyle(Color.muted).font(.label(16, .medium)).multilineTextAlignment(.center)
                Button(lang.tr("Start drawing")) { book.start(.free) }
                    .font(.label(16)).foregroundStyle(Color.ink).padding(.horizontal, 22).frame(height: 48)
                    .background(Color.action, in: RoundedRectangle(cornerRadius: 12))
            }.padding(.top, 60)
        } else {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 15), count: columns), spacing: 20) {
                ForEach(book.works) { work in
                    Button { book.editing = work } label: {
                        VStack(alignment: .leading, spacing: 6) {
                            Preview(work: work).id(work.modified)
                            Text(lang.tr(work.title)).font(.label(18, .bold)).lineLimit(2).minimumScaleFactor(0.8)
                            Text(detail(work)).font(.label(13)).foregroundStyle(Color.muted)
                        }
                    }
                    .accessibilityIdentifier("art-\(work.id)")
                    .overlay(alignment: .topTrailing) {
                        Menu {
                            Button(lang.tr("Delete drawing"), systemImage: "trash", role: .destructive) { deleteCandidate = work }
                        } label: {
                            CircleIcon(symbol: "ellipsis", size: 31).frame(width: 44, height: 44)
                        }.accessibilityLabel(lang.tr("Options for %@", lang.tr(work.title)))
                    }
                }
            }
            .alert(lang.tr("Delete this drawing?"), isPresented: Binding(get: { deleteCandidate != nil }, set: { if !$0 { deleteCandidate = nil } }), presenting: deleteCandidate) { work in
                Button(lang.tr("Delete"), role: .destructive) {
                    do { try book.delete(work) } catch { deleteError = true }
                }
                Button(lang.tr("Keep it"), role: .cancel) {}
            } message: { _ in Text(lang.tr("You won't be able to get it back.")) }
            .alert(lang.tr("Couldn’t delete the drawing"), isPresented: $deleteError) { Button(lang.tr("OK")) {} }
        }
    }

    private func detail(_ work: Artwork) -> String {
        if work.activity == .lesson {
            return work.finished ? lang.tr("Lesson complete") : lang.tr("Step %d of %d", work.step, work.design?.steps.count ?? 0)
        }
        if let page = work.pageNumber { return lang.tr("Page %d", page) }
        return work.modified.formatted(.dateTime.day().month().year().hour().minute().locale(lang))
    }

    private struct Preview: View {
        let work: Artwork
        @State private var image: UIImage?
        var body: some View {
            Color.white.aspectRatio(1, contentMode: .fit)
                .overlay {
                    if work.activity == .lesson, !work.hasArt, let design = work.design {
                        Illustration(design: design, mode: .guide(step: work.step, paper: true)).padding()
                    } else if let image { Image(uiImage: image).resizable().scaledToFit() }
                }
                .clipShape(RoundedRectangle(cornerRadius: 19))
                .overlay(RoundedRectangle(cornerRadius: 19).strokeBorder(Color.rule))
                .task { image = work.picture(width: 450) }
        }
    }
}
