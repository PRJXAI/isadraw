import SwiftUI

extension Color {
    init(rgb: Int) {
        self.init(.sRGB, red: Double(rgb >> 16 & 255) / 255, green: Double(rgb >> 8 & 255) / 255, blue: Double(rgb & 255) / 255)
    }
    static let ink = Color(rgb: 0x141418)
    static let muted = Color(rgb: 0xB2B2BC)
    static let action = Color(rgb: 0xD5FC54)
    static let studio = Color(rgb: 0x121215)
    static let surface = Color(rgb: 0x222226)
    static let rule = Color(rgb: 0x39393F)
}

extension Font {
    static func label(_ size: CGFloat, _ weight: Weight = .semibold) -> Font {
        .system(size: size, weight: weight)
    }
}

struct Press: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.97 : 1)
            .opacity(configuration.isPressed ? 0.8 : 1)
            .animation(.easeOut(duration: 0.13), value: configuration.isPressed)
    }
}

struct CircleIcon: View {
    let symbol: String
    var size: CGFloat = 44
    var body: some View {
        Image(systemName: symbol)
            .font(.label(size * 0.45))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(Color.surface, in: Circle())
            .overlay(Circle().strokeBorder(Color.rule))
    }
}

struct Brand: View {
    @Environment(\.colorScheme) private var scheme
    var body: some View {
        HStack(spacing: 8) {
            Image("Stroke").renderingMode(.template).resizable().frame(width: 35, height: 35)
                .foregroundStyle(scheme == .dark ? Color.action : Color.ink)
            Text("IsaDraw").font(.system(size: 30, weight: .heavy).italic()).tracking(-1.5)
        }.accessibilityElement(children: .ignore).accessibilityLabel("IsaDraw")
    }
}

// A screen-print dot field and marks around the shoe, never on the tracing layer.
struct PosterArt: View {
    var body: some View {
        Canvas { context, size in
            context.scaleBy(x: size.width / 320, y: size.height / 320)
            var dots = Path()
            for i in 0..<38 {
                for j in 0..<40 {
                    let x = CGFloat(i) * 9, y = CGFloat(j) * 9
                    let radius = 3.6 - hypot(x - 222, y - 165) / 46
                    if radius > 0.3 { dots.addPath(ellipse(x, y, radius, radius)) }
                }
            }
            context.fill(dots, with: .color(Color(rgb: 0x7B60ED).opacity(0.65)))
            context.fill(curve("M 21 181 L 341 1 L 332 51 L 98 165 L 355 62 L 351 132 L 50 259 L 243 154 Z"), with: .color(.white.opacity(0.55)))
            context.fill(curve("M 56 156 L 246 15 L 191 85 L 275 45 L 101 179 L 175 91 Z"), with: .color(Color.action))
            context.stroke(curve("M 90 83 L 65 56 M 118 68 L 107 34 M 74 105 L 43 94 M 239 274 Q 289 258 312 222 M 269 278 Q 290 268 300 254"), with: .color(Color.ink), style: StrokeStyle(lineWidth: 4, lineCap: .round))
        }.accessibilityHidden(true)
    }
}
