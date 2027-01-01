import XCTest
import PencilKit
import PDFKit
import SwiftUI
@testable import IsaDraw

@MainActor final class ArtworkTests: XCTestCase {
    func testEveryLessonHasVisibleNewLines() async throws {
        XCTAssertEqual(Set(Design.all.map(\.id)).count, Design.all.count)
        for design in Design.all {
            XCTAssertEqual(design.palette.count, 6)
            XCTAssertEqual(Set(design.palette + [snow, outline]).count, 8)
            for index in design.steps.indices {
                let guide = Illustration(design: design, mode: .guide(step: index + 1, paper: true))
                    .frame(width: 320, height: 320).background(.white)
                let image = try XCTUnwrap(ImageRenderer(content: guide).uiImage)
                let pixels = try rgba(image)
                var count = 0
                var aboveAnkle = false
                for pixel in stride(from: 0, to: pixels.count, by: 4) {
                    if pixels[pixel] < 80 && pixels[pixel + 2] > 200 {
                        if pixel < 110 * 320 * 4 { aboveAnkle = true }
                        count += 1
                        if count > 80 { break }
                    }
                }
                XCTAssertGreaterThan(count, 80, "Missing guide in \(design.id), step \(index + 1)")
                if design.id == Design.kicks.id && index == 1 {
                    // The tongue and heel panels must not mask the ankle before step three.
                    XCTAssertTrue(aboveAnkle)
                }
            }
        }
    }

    func testLibraryIsDistinctPaintableAndBilingual() async throws {
        let it = AppLanguage.it.locale()
        let en = AppLanguage.en.locale()
        let keys = try XCTUnwrap(Bundle.main.url(forResource: "Localizable", withExtension: "strings", subdirectory: nil, localization: "it"))
        let dictionary = try PropertyListDecoder().decode([String: String].self, from: Data(contentsOf: keys))
        let library = Design.all
        XCTAssertGreaterThanOrEqual(library.count, 200)
        XCTAssertEqual(library.count, Set(library.map(\.title)).count)
        XCTAssertEqual(library.count, Set(library.map { it.tr($0.title) }).count)
        for topic in Design.Topic.allCases {
            XCTAssertTrue(library.contains { $0.topic == topic })
            XCTAssertNotNil(dictionary[topic.rawValue])
        }
        var outlines = Set<Data>()
        for design in library {
            XCTAssertTrue((3...6).contains(design.steps.count), design.id)
            if design.topic == .museum { XCTAssertFalse(design.artist?.isEmpty ?? true) }
            for key in [design.title] + design.steps {
                XCTAssertFalse(dictionary[key]?.isEmpty ?? true, key)
                XCTAssertEqual(it.tr(key), dictionary[key])
                XCTAssertEqual(en.tr(key), key)
            }
            // Compare the unpainted silhouettes, not the suggested palettes or IDs.
            let page = Illustration(design: design, mode: .coloring([:])).frame(width: 128, height: 128)
            let outline = try rgba(XCTUnwrap(ImageRenderer(content: page).uiImage))
            XCTAssertTrue(outlines.insert(Data(outline)).inserted, "Duplicate drawing: \(design.id)")
            var regions = Set<Int>()
            for x in stride(from: 8, to: 320, by: 16) {
                for y in stride(from: 8, to: 320, by: 16) {
                    let region = design.region(at: CGPoint(x: x, y: y))
                    if region >= 0 { regions.insert(region) }
                }
            }
            XCTAssertGreaterThanOrEqual(regions.count, 3, design.id)
        }
    }

    func testLanguageResolutionAndSearch() async throws {
        let it = AppLanguage.system.locale(preferences: ["it-CH", "en-US"])
        XCTAssertEqual(it.tr("Notebook"), "Quaderno")
        XCTAssertEqual(AppLanguage.system.locale(preferences: ["en-GB", "it-IT"]).tr("Notebook"), "Notebook")
        XCTAssertEqual(AppLanguage.system.locale(preferences: ["de"]).tr("Notebook"), "Notebook")
        XCTAssertEqual(AppLanguage.en.locale(preferences: ["it-IT"]).tr("Notebook"), "Notebook")
        XCTAssertEqual(AppLanguage.it.locale(preferences: ["en-US"]).tr("Page %d", 2), "Pagina 2")
        let starry = try XCTUnwrap(Design.byID["masters-starry-night"])
        XCTAssertTrue(starry.matches("notte Gogh", locale: it))
        XCTAssertTrue(starry.matches("starry", locale: it))
        XCTAssertFalse(starry.matches("notte lisa", locale: it))
        XCTAssertTrue(try XCTUnwrap(Design.byID["masters-scream"]).matches("l'urlo", locale: it))
        XCTAssertTrue(DollStudio.designs.contains { $0.matches("bambole console", locale: it) })
    }

    func testNotebookRetainsInkAndRejectsUnreadablePages() async throws {
        let page1 = Artwork(activity: .free, sheet: .ruled, pageNumber: 1)
        let session = DrawingSession(page1)
        session.tool = .crayon
        let points = [CGPoint(x: 70, y: 110), CGPoint(x: 770, y: 840)].map {
            PKStrokePoint(location: $0, timeOffset: $0.x / 1000, size: CGSize(width: 8, height: 8),
                          opacity: 1, force: 1, azimuth: 0, altitude: 1)
        }
        let stroke = PKStroke(ink: PKInk(.pen, color: .black), path: PKStrokePath(controlPoints: points, creationDate: Date()))
        session.surface.drawing = PKDrawing(strokes: [stroke])
        let snapshot = session.snapshot()
        let data = try PropertyListEncoder().encode(snapshot)
        let decoded = try PropertyListDecoder().decode(Artwork.self, from: data)
        session.clear()
        XCTAssertTrue(session.surface.history.canUndo)
        let page2 = Artwork(activity: .free, sheet: .dots, pageNumber: 2)
        try session.turn(to: page2)
        XCTAssertFalse(session.hasMarks)
        XCTAssertFalse(session.surface.history.canUndo)
        session.chooseSheet(.squares)
        XCTAssertEqual(session.snapshot().sheet, .squares)
        try session.turn(to: decoded)
        XCTAssertEqual(session.surface.drawing.strokes.count, 1)
        XCTAssertEqual(session.artwork.sheet, .ruled)
        XCTAssertEqual(session.tool, .crayon)
        var corrupt = page2
        corrupt.ink = Data([1, 2, 3])
        XCTAssertThrowsError(try session.turn(to: corrupt))
        XCTAssertEqual(session.artwork.id, page1.id)
        XCTAssertTrue(session.hasMarks)
        let ruled = try XCTUnwrap(page1.picture(width: 270)?.pngData())
        let dotted = try XCTUnwrap(page2.picture(width: 270)?.pngData())
        XCTAssertNotEqual(ruled, dotted)
    }

    func testPaperZoomKeepsDetailAndClampsPan() async {
        let zoom = PaperFocus().adjusted(by: 2, around: UnitPoint(x: 0.25, y: 0.75))
        XCTAssertEqual(zoom.offset, CGSize(width: 0.25, height: -0.25))
        let extreme = zoom.adjusted(by: 10, drag: CGSize(width: 30, height: -30))
        XCTAssertEqual(extreme.scale, 5)
        XCTAssertEqual(extreme.offset, CGSize(width: 2, height: -2))
        let reset = extreme.adjusted(by: 0.1)
        XCTAssertEqual(reset.scale, 1)
        XCTAssertEqual(reset.offset, .zero)
    }

    func testArtworkNeverExportsTheLessonGuide() async throws {
        var work = Artwork(activity: .lesson, designID: Design.spaceCat.id)
        work.step = 6
        let image = try XCTUnwrap(work.picture(width: 320))
        XCTAssertTrue(try rgba(image).allSatisfy { $0 == 255 })
    }

    func testFillUsesConnectedShapesAndSurvivesSaving() async throws {
        let dino = Design.dino
        let head = dino.region(at: CGPoint(x: 150, y: 80))
        XCTAssertEqual(head, dino.region(at: CGPoint(x: 140, y: 222)))
        XCTAssertNotEqual(head, dino.region(at: CGPoint(x: 20, y: 20)))
        var work = Artwork(activity: .coloring, designID: dino.id)
        work.fills[head] = 0xFF0000
        let data = try PropertyListEncoder().encode(work)
        let copy = try PropertyListDecoder().decode(Artwork.self, from: data)
        let pixels = try rgba(XCTUnwrap(copy.picture(width: 320)))
        let inside = (80 * 320 + 150) * 4
        XCTAssertEqual(Array(pixels[inside..<inside+4]), [255, 0, 0, 255])
        XCTAssertEqual(Array(pixels.prefix(4)), [255, 255, 255, 255])
    }

    func testOriginalSketchbookIDsStillOpenWithoutNotebookFields() async throws {
        let ids = ["dino", "pup", "bunny", "wave", "fox", "morpho", "crane", "space-cat", "rocket",
                   "saturn", "kicks", "headphones", "skate", "sundae", "tea", "melon"]
        for id in ids {
            let original = Artwork(activity: .lesson, designID: id, step: 2)
            let data = try PropertyListEncoder().encode(original)
            var restored = try PropertyListDecoder().decode(Artwork.self, from: data)
            XCTAssertTrue(restored.validate(), id)
            XCTAssertEqual(restored.design?.id, id)
            XCTAssertNil(restored.pageNumber)
            XCTAssertNil(restored.sheet)
        }
    }

    func testGoldfishPageRetainsSavedPaintSlots() async throws {
        let design = try XCTUnwrap(Design.byID["masters-goldfish"])
        XCTAssertEqual(design.steps.count, 5)
        let patches = design.parts.indices.filter { design.parts[$0].kind == .patch }
        XCTAssertEqual(patches, [0, 1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19])
        XCTAssertEqual(design.region(at: CGPoint(x: 118, y: 145)), 13)
        XCTAssertEqual(design.region(at: CGPoint(x: 180, y: 195)), 19)
    }

    func testInvalidSavedStepAndMissingLesson() async {
        var work = Artwork(activity: .lesson, designID: Design.dino.id)
        work.step = 0
        XCTAssertTrue(work.validate())
        XCTAssertEqual(work.step, 1)
        work.step = Int.max
        XCTAssertTrue(work.validate())
        XCTAssertEqual(work.step, Design.dino.steps.count)
        work.designID = "missing"
        XCTAssertFalse(work.validate())
        var invalidPage = Artwork(activity: .free, pageNumber: Int.max)
        XCTAssertFalse(invalidPage.validate())
        invalidPage.pageNumber = -1
        XCTAssertFalse(invalidPage.validate())
    }

    func testItalianWorksheetTitleCreditAndLesson() async throws {
        let design = try XCTUnwrap(Design.byID["masters-starry-night"])
        for coloring in [false, true] {
            let url = try Worksheet.pdf(for: design, coloring: coloring, locale: AppLanguage.it.locale())
            let document = try XCTUnwrap(PDFDocument(url: url))
            let text = try XCTUnwrap(document.string)
            XCTAssertTrue(text.contains("Notte stellata"), text)
            XCTAssertTrue(text.contains("Vincent van Gogh"), text)
            XCTAssertEqual(text.contains("Disegna uno spicchio"), !coloring, text)
            XCTAssertFalse(text.contains("The Starry Night"))
        }
    }

    func testWorksheetIncludesArtworkInBothModes() async throws {
        for design in [Design.spaceCat, .featured] {
            try checkWorksheet(for: design, coloring: false)
            try checkWorksheet(for: design, coloring: true)
        }
    }

    private func checkWorksheet(for design: Design, coloring: Bool) throws {
        let url = try Worksheet.pdf(for: design, coloring: coloring)
        let document = try XCTUnwrap(CGPDFDocument(url as CFURL))
        XCTAssertEqual(document.numberOfPages, 1)
        let page = try XCTUnwrap(document.page(at: 1))
        let bounds = page.getBoxRect(.mediaBox)
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        let image = UIGraphicsImageRenderer(bounds: bounds, format: format).image { context in
            UIColor.white.setFill()
            context.fill(bounds)
            context.cgContext.translateBy(x: 0, y: bounds.height)
            context.cgContext.scaleBy(x: 1, y: -1)
            context.cgContext.drawPDFPage(page)
        }
        let sample = try rgba(image)
        let middle = sample[sample.count / 4 ..< sample.count * 3 / 4]
        XCTAssertGreaterThan(middle.filter { $0 < 200 }.count, 5000)
    }

    private func rgba(_ image: UIImage) throws -> [UInt8] {
        let cg = try XCTUnwrap(image.cgImage)
        var bytes = [UInt8](repeating: 0, count: cg.width * cg.height * 4)
        try bytes.withUnsafeMutableBytes { data in
            let context = try XCTUnwrap(CGContext(data: data.baseAddress, width: cg.width, height: cg.height,
                bitsPerComponent: 8, bytesPerRow: cg.width * 4, space: CGColorSpaceCreateDeviceRGB(),
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue))
            context.draw(cg, in: CGRect(x: 0, y: 0, width: cg.width, height: cg.height))
        }
        return bytes
    }
}
