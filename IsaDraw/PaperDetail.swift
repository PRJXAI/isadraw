import SwiftUI

// Keep the focus relative to the illustration, not to the device's screen.
// This makes it possible to compare one small detail across steps and rotations.
struct PaperFocus {
    var scale: CGFloat = 1
    var offset = CGSize.zero

    func adjusted(by factor: CGFloat, around anchor: UnitPoint = .center, drag: CGSize = .zero) -> PaperFocus {
        let zoom = min(5, max(1, scale * factor))
        let ratio = zoom / scale
        let limit = (zoom - 1) / 2
        func axis(_ value: CGFloat, _ center: CGFloat, _ delta: CGFloat) -> CGFloat {
            let shifted = value * ratio + (center - 0.5) * (1 - ratio) + delta
            return min(limit, max(-limit, shifted))
        }
        let position = CGSize(width: axis(offset.width, anchor.x, drag.width),
                              height: axis(offset.height, anchor.y, drag.height))
        return PaperFocus(scale: zoom, offset: position)
    }
}

struct PaperDetail: ViewModifier {
    @Binding var focus: PaperFocus
    @GestureState private var gesture: PaperFocus?

    func body(content: Content) -> some View {
        GeometryReader { geo in
            let side = max(1, geo.size.width)
            let preview = gesture ?? focus
            let zoom = MagnifyGesture()
                .updating($gesture) { value, state, _ in
                    state = focus.adjusted(by: value.magnification, around: value.startAnchor)
                }
                .onEnded { value in focus = focus.adjusted(by: value.magnification, around: value.startAnchor) }
            let drag = DragGesture()
                .updating($gesture) { value, state, _ in
                    state = panned(value.translation, side: side)
                }
                .onEnded { focus = panned($0.translation, side: side) }
            content
                .scaleEffect(preview.scale)
                .offset(x: preview.offset.width * side, y: preview.offset.height * side)
                .frame(width: side, height: side)
                .contentShape(Rectangle())
                .gesture(zoom.exclusively(before: drag))
                .onTapGesture(count: 2) { point in
                    let anchor = UnitPoint(x: point.x / side, y: point.y / side)
                    focus = focus.scale == 1 ? focus.adjusted(by: 2, around: anchor) : PaperFocus()
                }
        }
    }

    private func panned(_ distance: CGSize, side: CGFloat) -> PaperFocus {
        focus.adjusted(by: 1, drag: CGSize(width: distance.width / side, height: distance.height / side))
    }
}

struct PaperMagnifier: View {
    @Environment(\.locale) private var lang
    @Binding var focus: PaperFocus

    var body: some View {
        HStack(spacing: 0) {
            Button { focus = focus.adjusted(by: 0.5) } label: {
                Image(systemName: "minus").frame(width: 44, height: 44)
            }.accessibilityLabel(lang.tr("Zoom out")).disabled(focus.scale <= 1)
            Button { focus = PaperFocus() } label: {
                Text("\(Double(focus.scale).formatted(.number.precision(.fractionLength(0...1)).locale(lang)))×").monospacedDigit().frame(minWidth: 44, minHeight: 44)
            }.accessibilityLabel(lang.tr("Fit drawing")).accessibilityValue(Double(focus.scale).formatted(.percent.precision(.fractionLength(0)).locale(lang)))
            Button { focus = focus.adjusted(by: 2) } label: {
                Image(systemName: "plus").frame(width: 44, height: 44)
            }.accessibilityLabel(lang.tr("Zoom in")).disabled(focus.scale >= 5)
        }.font(.label(15, .bold)).background(Color.surface, in: RoundedRectangle(cornerRadius: 12))
    }
}
