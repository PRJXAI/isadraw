import SwiftUI

struct SharedItem: Identifiable {
    let id = UUID()
    let item: Any
}

struct ActivitySheet: UIViewControllerRepresentable {
    let item: Any
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: [item], applicationActivities: nil)
    }
    func updateUIViewController(_ controller: UIActivityViewController, context: Context) {}
}

@MainActor enum Worksheet {
    static func pdf(for design: Design, coloring: Bool, locale: Locale = Locale(identifier: "en")) throws -> URL {
        let file = URL.temporaryDirectory.appending(path: "IsaDraw-\(design.id)-\(coloring ? "color" : "steps").pdf")
        let page = VStack(spacing: 18) {
            HStack {
                Brand()
                Spacer()
                VStack(alignment: .trailing) {
                    Text(locale.tr(design.title)).font(.label(25, .bold)).lineLimit(1).minimumScaleFactor(0.7)
                    if let artist = design.artist { Text(locale.tr("After %@", artist)).font(.label(14)) }
                }
            }
            if coloring {
                Spacer()
                Illustration(design: design, mode: .coloring([:]))
                Spacer()
            } else {
                Grid(horizontalSpacing: 28, verticalSpacing: 15) {
                    ForEach(0..<(design.steps.count + 1) / 2, id: \.self) { row in
                        GridRow {
                            ForEach(0..<2, id: \.self) { column in
                                let index = row * 2 + column
                                if index < design.steps.count {
                                    VStack {
                                        Illustration(design: design, mode: .guide(step: index + 1, paper: true)).frame(height: 154)
                                        Text("\(index + 1). \(locale.tr(design.steps[index]))").font(.label(13)).lineLimit(3).minimumScaleFactor(0.75)
                                            .frame(width: 248, height: 48, alignment: .topLeading)
                                    }
                                }
                            }
                        }
                    }
                }
                Spacer(minLength: 0)
            }
        }
        .foregroundStyle(Color.ink).padding(36).frame(width: 612, height: 792)
        .environment(\.locale, locale)
        .environment(\.dynamicTypeSize, .large)
        .environment(\.colorScheme, .light)
        let renderer = ImageRenderer(content: page)
        let pdf = UIGraphicsPDFRenderer(bounds: CGRect(x: 0, y: 0, width: 612, height: 792))
        try pdf.writePDF(to: file) { page in
            page.beginPage()
            let context = page.cgContext
            context.translateBy(x: 0, y: 792)
            context.scaleBy(x: 1, y: -1)
            renderer.render(rasterizationScale: 3) { _, draw in draw(context) }
        }
        return file
    }
}
