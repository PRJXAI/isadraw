import SwiftUI

enum SheetStyle: String, Codable, CaseIterable {
    case blank = "Blank", ruled = "Lined", squares = "Squared", dots = "Dotted"

    var symbol: String {
        switch self {
        case .blank: "rectangle.portrait"
        case .ruled: "line.3.horizontal"
        case .squares: "grid"
        case .dots: "circle.grid.3x3.fill"
        }
    }
}

/// The same sheet is used underneath PencilKit, in the gallery and in exports.
/// All dimensions are in the sketchbook's 900 × 1200 document coordinates.
struct NotebookSheet: View {
    let style: SheetStyle

    var body: some View {
        Canvas { context, size in
            guard style != .blank else { return }
            context.scaleBy(x: size.width / 900, y: size.height / 1200)
            context.fill(Path(CGRect(x: 0, y: 0, width: 900, height: 1200)), with: .color(Color(rgb: 0xFFFEF9)))
            if style == .dots {
                var dots = Path()
                for y in stride(from: 40, to: 1200, by: 40) {
                    for x in stride(from: 30, to: 900, by: 40) {
                        dots.addEllipse(in: CGRect(x: x, y: y, width: 4, height: 4))
                    }
                }
                context.fill(dots, with: .color(Color(rgb: 0xB5C2D6)))
                return
            }
            var rules = Path()
            if style == .squares {
                for x in stride(from: 30, to: 900, by: 40) {
                    rules.move(to: CGPoint(x: x, y: 0)); rules.addLine(to: CGPoint(x: x, y: 1200))
                }
            }
            let start = style == .ruled ? 126 : 40
            for y in stride(from: start, to: 1200, by: style == .ruled ? 62 : 40) {
                rules.move(to: CGPoint(x: 0, y: y)); rules.addLine(to: CGPoint(x: 900, y: y))
            }
            context.stroke(rules, with: .color(Color(rgb: 0xBFD5EC)), lineWidth: 2)
            if style == .ruled {
                context.stroke(curve("M 96 0 L 96 1200"), with: .color(Color(rgb: 0xF4A4AA)), lineWidth: 2.5)
                for y in [CGFloat(155), 590, 1026] {
                    context.fill(ellipse(43, y, 14, 14), with: .color(Color(rgb: 0xD6DAE1)))
                    context.fill(ellipse(43, y + 3, 10, 10), with: .color(Color(rgb: 0xF4F4EF)))
                }
            }
        }
        .accessibilityHidden(true)
    }
}
