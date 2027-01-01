import SwiftUI

// All pictures live on the same 320-point square. A part's position in the
// array is its paint order; its step is when the artist learns to draw it.
struct Design: Identifiable {
    enum Topic: String, CaseIterable {
        case animals = "Animals", dolls = "Fashion dolls", scenes = "Worlds", museum = "Artists"
        case fractals = "Fractals", abstract = "Abstract"
        case street = "Street", outdoors = "Nature", space = "Space", treats = "Treats"
    }
    let id: String
    let title: String
    let topic: Topic
    let paper: Int
    let palette: [Int]
    let steps: [String]
    let parts: [Part]
    // When a lesson starts from simple construction shapes, show their
    // complete contours until a later step draws a panel over them.
    var showConstruction = false
    var artist: String? = nil

    static let featured = kicks
    static let highlights = [DollStudio.designs[0], ArtMuseum.designs[0], Worlds.designs[0],
                             Wildlife.designs[0], PatternLab.fractals[0], PatternLab.abstract[0]]

    // Mix subjects in the unfiltered feed; each topic still keeps its teaching order.
    static let all: [Design] = {
        let originals = [wave, dino, headphones, fox, butterfly, deck, crane, kicks,
                         sundae, rocket, pup, tea, planet, bunny, melon, spaceCat]
        let sets = [DollStudio.designs, ArtMuseum.designs, originals, Worlds.designs,
                    Wildlife.designs, PatternLab.fractals, PatternLab.abstract]
        return (0..<(sets.map(\.count).max() ?? 0)).flatMap { row in
            sets.compactMap { row < $0.count ? $0[row] : nil }
        }
    }()
    static let byID = Dictionary(uniqueKeysWithValues: all.map { ($0.id, $0) })

    func matches(_ query: String, locale: Locale) -> Bool {
        let words = query.replacingOccurrences(of: "’", with: "'").split(whereSeparator: \.isWhitespace)
        guard !words.isEmpty else { return true }
        var terms = [title, locale.tr(title), artist ?? "", topic.rawValue, locale.tr(topic.rawValue), id]
        switch topic {
        case .dolls:
            terms += ["gadgets fashion bambole accessori", steps.last ?? "", locale.tr(steps.last ?? "")]
        case .scenes: terms.append("landscape environment scenes panorami paesaggi ambienti")
        case .museum: terms.append("paintings museum artist quadri dipinti artisti museo")
        case .fractals: terms.append("abstract art arte astratta")
        default: break
        }
        let search = terms.joined(separator: " ").replacingOccurrences(of: "’", with: "'")
        return words.allSatisfy { search.range(of: String($0), options: [.caseInsensitive, .diacriticInsensitive]) != nil }
    }

    func region(at point: CGPoint) -> Int {
        let index = parts.indices.reversed().first {
            parts[$0].kind == .patch && parts[$0].path.contains(point)
        }
        return index.map { parts[$0].region ?? $0 } ?? -1 // the page background
    }
}

struct Part {
    enum Kind { case patch, ink, accent }
    let step: Int
    let path: Path
    let kind: Kind
    let color: Int
    let weight: CGFloat
    // Where an open contour joins the rest of the drawing, share its paint
    // with the adjoining patches instead of inventing an invisible boundary.
    var region: Int?
}

let outline = 0x202136
let snow = 0xFFFFFF

// Small absolute path vocabulary for our original artwork.
func curve(_ commands: String) -> Path {
    var tokens = commands.split(separator: " ").makeIterator()
    func point() -> CGPoint {
        CGPoint(x: Double(tokens.next()!)!, y: Double(tokens.next()!)!)
    }
    var result = Path()
    while let command = tokens.next() {
        switch command {
        case "M": result.move(to: point())
        case "L": result.addLine(to: point())
        case "Q":
            let control = point()
            result.addQuadCurve(to: point(), control: control)
        case "C":
            let first = point(), second = point()
            result.addCurve(to: point(), control1: first, control2: second)
        case "Z": result.closeSubpath()
        default: preconditionFailure("Invalid drawing command: \(command)")
        }
    }
    return result
}

func ellipse(_ x: CGFloat, _ y: CGFloat, _ rx: CGFloat, _ ry: CGFloat) -> Path {
    Path(ellipseIn: CGRect(x: x - rx, y: y - ry, width: rx * 2, height: ry * 2))
}

func patch(_ step: Int, _ color: Int, _ path: String, _ width: CGFloat = 6, region: Int? = nil) -> Part {
    Part(step: step, path: curve(path), kind: .patch, color: color, weight: width, region: region)
}

func oval(_ step: Int, _ color: Int, _ x: CGFloat, _ y: CGFloat, _ rx: CGFloat, _ ry: CGFloat, _ width: CGFloat = 6) -> Part {
    Part(step: step, path: ellipse(x, y, rx, ry), kind: .patch, color: color, weight: width)
}

func line(_ step: Int, _ path: String, _ width: CGFloat = 5) -> Part {
    Part(step: step, path: curve(path), kind: .ink, color: outline, weight: width)
}

func dot(_ step: Int, _ x: CGFloat, _ y: CGFloat, _ radius: CGFloat, _ height: CGFloat? = nil, _ color: Int = outline) -> Part {
    Part(step: step, path: ellipse(x, y, radius, height ?? radius), kind: .ink, color: color, weight: 0)
}

// Highlights, blush and shadows appear in the painted example only.
func shine(_ color: Int, _ path: String, _ width: CGFloat = 0) -> Part {
    Part(step: 0, path: curve(path), kind: .accent, color: color, weight: width)
}

func spot(_ color: Int, _ x: CGFloat, _ y: CGFloat, _ rx: CGFloat, _ ry: CGFloat) -> Part {
    Part(step: 0, path: ellipse(x, y, rx, ry), kind: .accent, color: color, weight: 0)
}

func eye(_ step: Int, _ x: CGFloat, _ y: CGFloat, _ r: CGFloat = 9) -> [Part] {
    [dot(step, x, y, r, r * 1.16), dot(step, x - r * 0.26, y - r * 0.38, r * 0.34, nil, snow)]
}

func twinkle(_ step: Int, _ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ color: Int = 0xFFCE38) -> Part {
    var path = Path()
    path.move(to: CGPoint(x: x, y: y - r))
    for (a, b) in [(1.0,0.0), (0,1.0), (-1.0,0), (0,-1.0)] {
        path.addQuadCurve(to: CGPoint(x: x + a * r * 0.78, y: y + b * r), control: CGPoint(x: x, y: y))
    }
    path.closeSubpath()
    return Part(step: step, path: path, kind: .patch, color: color, weight: 4)
}

enum IllustrationMode {
    case example
    case coloring([Int: Int])
    case outlines
    case guide(step: Int, paper: Bool, progress: Double = 1)
}

struct Illustration: View {
    let design: Design
    var mode: IllustrationMode = .example

    var body: some View {
        Canvas { context, size in
            let side = min(size.width, size.height)
            context.translateBy(x: (size.width - side) / 2, y: (size.height - side) / 2)
            context.scaleBy(x: side / 320, y: side / 320)
            if case .coloring(let fills) = mode, let background = fills[-1] {
                context.fill(Path(CGRect(x: 0, y: 0, width: 320, height: 320)), with: .color(Color(rgb: background)))
            }
            for (index, part) in design.parts.enumerated() {
                if part.kind == .accent {
                    guard case .example = mode else { continue }
                }
                var ink = part.kind == .patch ? outline : part.color
                var fill = part.color
                var path = part.path
                var weight = part.weight
                switch mode {
                case .example, .outlines: break
                case .coloring(let fills):
                    fill = fills[part.region ?? index] ?? snow
                case .guide(let step, let paper, let progress):
                    if part.step > step && design.showConstruction { continue }
                    fill = snow
                    // Other lessons trace only the edges visible in the final picture.
                    if part.step > step || part.color == snow && part.kind == .ink {
                        ink = snow
                    } else if part.step == step {
                        ink = paper ? 0x215EEE : 0x79A5FF
                        if progress < 1 { path = path.trimmedPath(from: 0, to: progress) }
                    } else {
                        ink = paper ? outline : 0xCED1DD
                    }
                    if !paper { weight *= 0.72 }
                }
                if part.kind == .patch {
                    if case .outlines = mode { context.blendMode = .clear }
                    context.fill(part.path, with: .color(Color(rgb: fill)))
                    context.blendMode = .normal
                }
                if weight > 0 {
                    context.stroke(path, with: .color(Color(rgb: ink)), style: StrokeStyle(lineWidth: weight, lineCap: .round, lineJoin: .round))
                } else {
                    context.fill(path, with: .color(Color(rgb: ink)))
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityHidden(true)
    }
}
