import SwiftUI

struct Toolbox: View {
    @Environment(\.locale) private var lang
    @ObservedObject var session: DrawingSession

    var body: some View {
        VStack(spacing: 3) {
            HStack(spacing: 2) {
                ForEach(DrawingTool.allCases, id: \.self) { tool in
                    if tool != .fill || session.artwork.activity == .coloring {
                        let selected = session.tool == tool
                        Button { session.tool = tool } label: {
                            VStack(spacing: 3) {
                                Image(systemName: tool.icon).font(.label(20)).frame(height: 23)
                                Text(lang.tr(tool.rawValue)).font(.label(12)).lineLimit(1).minimumScaleFactor(0.74)
                            }
                            .foregroundStyle(selected ? Color.ink : .white)
                            .frame(maxWidth: .infinity).frame(height: 52)
                            .background(selected ? Color.action : .clear, in: RoundedRectangle(cornerRadius: 10))
                            .contentShape(Rectangle())
                        }
                        .accessibilityLabel(lang.tr(tool.rawValue))
                        .accessibilityAddTraits(selected ? .isSelected : [])
                    }
                }
            }
            HStack(spacing: 0) {
                ForEach(session.palette, id: \.self) { rgb in
                    let selected = session.color == rgb && session.tool != .eraser
                    Button { session.chooseColor(rgb) } label: {
                        Circle().fill(Color(rgb: rgb))
                            .overlay(Circle().strokeBorder(Color.white.opacity(0.32)))
                            .padding(3.5)
                            .overlay(Circle().strokeBorder(selected ? Color.white : .clear, lineWidth: 2))
                            .frame(maxWidth: 41, maxHeight: 41)
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .contentShape(Rectangle())
                    }
                    .accessibilityLabel(UIColor(Color(rgb: rgb)).accessibilityName)
                    .accessibilityIdentifier("swatch-\(rgb)")
                    .accessibilityAddTraits(selected ? .isSelected : [])
                }
                ColorPicker(lang.tr("Choose another color"), selection: pickerColor, supportsOpacity: false)
                    .labelsHidden().frame(maxWidth: .infinity).frame(height: 44)
            }
            HStack(spacing: 2) {
                Button { session.surface.history.undo() } label: { historyIcon("arrow.uturn.backward", session.canUndo) }
                    .disabled(!session.canUndo).accessibilityLabel(lang.tr("Undo"))
                Button { session.surface.history.redo() } label: { historyIcon("arrow.uturn.forward", session.canRedo) }
                    .disabled(!session.canRedo).accessibilityLabel(lang.tr("Redo"))
                Divider().frame(height: 22).padding(.horizontal, 8)
                if session.tool == .fill {
                    Text(lang.tr("Tap a shape to fill it")).font(.label(15)).foregroundStyle(Color.muted)
                        .frame(maxWidth: .infinity)
                } else {
                    Slider(value: $session.thickness, in: 0...1) {
                        Text(lang.tr("Stroke size"))
                    } minimumValueLabel: { Circle().frame(width: 5, height: 5) }
                      maximumValueLabel: { Circle().frame(width: 20, height: 20) }
                    .tint(Color.action)
                    .padding(.trailing, 10)
                }
            }.frame(height: 44)
        }
        .padding(.horizontal, 8).padding(.vertical, 7)
        .frame(maxWidth: 590)
        .background(Color.surface, in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).strokeBorder(Color.rule))
    }

    private func historyIcon(_ symbol: String, _ enabled: Bool) -> some View {
        Image(systemName: symbol).font(.label(19)).frame(width: 44, height: 44)
            .opacity(enabled ? 1 : 0.3).contentShape(Rectangle())
    }

    private var pickerColor: Binding<Color> {
        Binding(get: { Color(rgb: session.color) }, set: { value in
            var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0
            if UIColor(value).getRed(&r, green: &g, blue: &b, alpha: nil) {
                func channel(_ v: CGFloat) -> Int { min(255, max(0, Int((v * 255).rounded()))) }
                session.chooseColor(channel(r) << 16 | channel(g) << 8 | channel(b))
            }
        })
    }
}
