import SwiftUI

@main
struct IsaDrawApp: App {
    @StateObject private var book = Sketchbook()
    @AppStorage("language") private var language = AppLanguage.system
    var body: some Scene {
        WindowGroup {
            StudioHome()
                .environmentObject(book)
                .environment(\.locale, language.locale())
                .preferredColorScheme(.dark)
                .tint(.action)
        }
    }
}

enum StudioTab: String, CaseIterable {
    case home = "Home", learn = "Learn", color = "Color", art = "My art"
    var icon: String {
        switch self {
        case .home: "square.grid.2x2"
        case .learn: "book"
        case .color: "paintpalette"
        case .art: "photo.stack"
        }
    }
}

struct StudioHome: View {
    @EnvironmentObject private var book: Sketchbook
    @Environment(\.locale) private var lang
    @Environment(\.horizontalSizeClass) private var sizeClass
    @State private var filter: Design.Topic?
    @State private var paperLibrary = false
    @State private var query = ""
    @State private var favoriteMode = Artwork.Activity.lesson

    var body: some View {
        GeometryReader { geo in
            let inset: CGFloat = geo.size.width > 600 ? 34 : 20
            let width = min(1024, geo.size.width - 2 * inset)
            let columns = max(2, Int((width + 12) / 190))
            VStack(spacing: 0) {
                ScrollView {
                    LazyVStack(spacing: 15, pinnedViews: [.sectionHeaders]) {
                        header
                        if book.showFavorites {
                            Picker(lang.tr("Activity"), selection: $favoriteMode) {
                                Text(lang.tr("Learn to draw")).tag(Artwork.Activity.lesson)
                                Text(lang.tr("Color in")).tag(Artwork.Activity.coloring)
                            }.pickerStyle(.segmented)
                            catalog(Design.all.filter { book.favorites.contains($0.id) }, columns: columns, activity: favoriteMode)
                        } else {
                            switch book.tab {
                            case .home:
                                shortcuts(width: width)
                                extraActions
                                VStack(spacing: 9) {
                                    HStack {
                                        Text(lang.tr("Drawing lessons")).font(.label(23, .bold)).tracking(-0.7).lineLimit(1).minimumScaleFactor(0.8)
                                        Spacer()
                                        Button { book.tab = .learn } label: {
                                            HStack(spacing: 5) {
                                                Text(lang.tr("See all %d", Design.all.count)).font(.label(15))
                                                Image(systemName: "chevron.right").font(.label(12, .heavy))
                                            }.foregroundStyle(Color.action).frame(minHeight: 44)
                                        }
                                    }
                                    catalog(Design.highlights, columns: min(3, columns), activity: .lesson)
                                }
                            case .learn, .color:
                                library(columns: columns)
                            case .art:
                                MyArt(columns: columns)
                            }
                        }
                    }
                    .frame(width: width)
                    .padding(.top, 12).padding(.bottom, 28)
                    .frame(maxWidth: .infinity)
                }
                .scrollIndicators(.hidden).scrollDismissesKeyboard(.immediately)
                .id(book.showFavorites ? "Favorites" : book.tab.rawValue)
                tabs
            }
        }
        .background(Color.studio.ignoresSafeArea())
        .foregroundStyle(.white)
        .buttonStyle(Press())
        .onChange(of: book.tab) { _, next in
            if next != .learn { paperLibrary = false }
            if next == .art || next == .home { query = ""; filter = nil }
        }
        .fullScreenCover(item: $book.editing) { artwork in
            Editor(artwork: artwork).environmentObject(book).environment(\.locale, lang)
        }
    }

    private var header: some View {
        HStack(spacing: 12) {
            if book.showFavorites {
                Button { book.showFavorites = false } label: { CircleIcon(symbol: "chevron.left") }
                    .accessibilityLabel(lang.tr("Back"))
                Text(lang.tr("Favorites")).font(.label(31, .bold))
            } else if book.tab == .home {
                Brand()
            } else {
                Text(lang.tr(book.tab == .learn ? "Learn to draw" : book.tab == .color ? "Coloring book" : "My art"))
                    .font(.label(30, .bold)).lineLimit(1).minimumScaleFactor(0.72)
            }
            Spacer()
            if !book.showFavorites {
                if book.tab == .home { LanguagePicker() }
                if book.tab == .art {
                    Button { book.start(.free) } label: { CircleIcon(symbol: "plus") }.accessibilityLabel(lang.tr("New drawing"))
                } else {
                    Button {
                        favoriteMode = book.tab == .color ? .coloring : .lesson
                        book.showFavorites = true
                    } label: { CircleIcon(symbol: "heart") }.accessibilityLabel(lang.tr("Favorites"))
                }
            }
        }.frame(minHeight: 46)
    }

    private func shortcuts(width: CGFloat) -> some View {
        let wide = width >= 660
        let layout = wide ? AnyLayout(HStackLayout(spacing: 16)) : AnyLayout(VStackLayout(spacing: 14))
        let actions = wide ? AnyLayout(VStackLayout(spacing: 14)) : AnyLayout(HStackLayout(spacing: 12))
        return layout {
            hero
                .frame(width: wide ? width * 0.62 : width, height: min(335, max(208, width * (wide ? 0.37 : 0.63))))
            actions {
                shortcut("Free draw", symbol: "pencil.and.scribble", primary: true) { book.start(.free) }
                shortcut("Color in", symbol: "swatchpalette.fill", primary: false) { book.tab = .color }
            }
            .frame(height: wide ? min(335, width * 0.37) : 68)
        }
    }

    private var hero: some View {
        let design = Design.featured
        return Button { book.start(.lesson, design) } label: {
            GeometryReader { geo in
                let w = geo.size.width, h = geo.size.height
                let size = min(w * 0.616, h * 1.08)
                let type = min(66, h * 0.2)
                let inset = max(17, min(30, w * 0.055))
                ZStack(alignment: .leading) {
                    LinearGradient(colors: [Color(rgb: 0xD5C9FF), Color(rgb: design.paper), Color(rgb: 0xA48CFF)], startPoint: .topLeading, endPoint: .bottomTrailing)
                    ZStack {
                        PosterArt()
                        Illustration(design: design)
                            .rotationEffect(.degrees(-15))
                            .shadow(color: Color.ink.opacity(0.9), radius: 0, x: 2, y: 4)
                    }
                    .frame(width: size, height: size)
                    .position(x: w * 0.678, y: h * 0.49)
                    Image("Grain").resizable(resizingMode: .tile).opacity(0.56)
                    VStack(alignment: .leading, spacing: 0) {
                        Text(lang.tr("FEATURED LESSON"))
                            .font(.system(size: min(13, w * 0.029), weight: .bold, design: .monospaced)).tracking(1)
                        Spacer(minLength: 3)
                        VStack(alignment: .leading, spacing: -type * 0.21) {
                            ForEach(lang.tr(design.title).split(separator: " "), id: \.self) { word in
                                Text(word).font(.system(size: type, weight: .black).width(.condensed).italic()).tracking(-type * 0.04)
                            }
                        }
                        Text(lang.tr("%d steps", design.steps.count)).font(.label(min(18, h * 0.066))).padding(.top, 5)
                        Spacer(minLength: 10)
                        HStack(spacing: 12) {
                            Text(lang.tr("Draw it")).font(.label(16, .bold))
                            Image(systemName: "arrow.up.right").font(.label(16, .bold))
                        }
                        .padding(.horizontal, 17).frame(height: 44)
                        .foregroundStyle(.white).background(Color.ink, in: RoundedRectangle(cornerRadius: 12))
                    }
                    .foregroundStyle(Color.ink).lineLimit(1).minimumScaleFactor(0.76)
                    .frame(width: w * 0.415, alignment: .leading)
                    .padding(inset)
                }
                .frame(width: w, height: h)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            }
        }
        .accessibilityLabel(lang.tr("Draw %@, featured lesson, %d steps", lang.tr(design.title), design.steps.count))
        .accessibilityIdentifier("featured")
    }

    private func shortcut(_ title: String, symbol: String, primary: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: symbol)
                    .font(.label(sizeClass == .regular ? 32 : 24, .medium))
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(primary ? Color.ink : Color(rgb: 0xB7A7FF), primary ? Color.ink : Color(rgb: 0xFF9163), Color.action)
                Text(lang.tr(title)).font(.label(sizeClass == .regular ? 21 : 17, .bold)).lineLimit(1).minimumScaleFactor(0.84)
            }
            .padding(.horizontal, 8).frame(maxWidth: .infinity, maxHeight: .infinity)
            .foregroundStyle(primary ? Color.ink : .white)
            .background(primary ? Color.action : Color.surface, in: RoundedRectangle(cornerRadius: 15))
            .overlay(RoundedRectangle(cornerRadius: 15).strokeBorder(primary ? .clear : Color.rule))
        }.accessibilityLabel(lang.tr(title))
    }

    @ViewBuilder private func library(columns: Int) -> some View {
        let lessons = book.tab == .learn
        let results = Design.all.filter { (filter == nil || $0.topic == filter) && $0.matches(query, locale: lang) }
        if lessons {
            Picker(lang.tr("Where to draw"), selection: $paperLibrary) {
                Text(lang.tr("Draw here")).tag(false)
                Text(lang.tr("On paper")).tag(true)
            }.pickerStyle(.segmented).frame(maxWidth: 430)
        }
        Section {
            if results.isEmpty {
                ContentUnavailableView(lang.tr("No designs found"), systemImage: "magnifyingglass",
                                       description: Text(lang.tr("Try another name or choose All.")))
            } else {
                catalog(results, columns: columns, activity: lessons ? .lesson : .coloring)
            }
        } header: {
            VStack(spacing: 9) {
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass").foregroundStyle(Color.muted)
                    TextField(lang.tr("Search designs or artists"), text: $query)
                        .accessibilityIdentifier("designSearch").autocorrectionDisabled().submitLabel(.search)
                    if !query.isEmpty {
                        Button { query = "" } label: {
                            Image(systemName: "xmark.circle.fill").frame(width: 40, height: 44)
                        }.accessibilityLabel(lang.tr("Clear search"))
                    }
                    Text(verbatim: String(results.count)).font(.label(14, .bold)).monospacedDigit()
                        .foregroundStyle(Color.action).accessibilityIdentifier("designCount")
                }
                .padding(.horizontal, 14).frame(height: 46)
                .background(Color.surface, in: RoundedRectangle(cornerRadius: 13))
                filters
            }.padding(.vertical, 6).background(Color.studio)
        }
    }

    private var extraActions: some View {
        HStack(spacing: 12) {
            Button { book.openNotebook() } label: {
                Label(lang.tr("Notebook"), systemImage: "book.closed").frame(maxWidth: .infinity, minHeight: 48)
            }.accessibilityIdentifier("notebook")
            Divider().frame(height: 25)
            Button {
                paperLibrary = true
                book.tab = .learn
            } label: {
                Label(lang.tr("Draw on paper"), systemImage: "doc.text.image").frame(maxWidth: .infinity, minHeight: 48)
            }.accessibilityIdentifier("paperLibrary")
        }
        .font(.label(15, .bold)).lineLimit(1).minimumScaleFactor(0.8)
        .background(Color.surface, in: RoundedRectangle(cornerRadius: 13))
    }

    private var filters: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 9) {
                ForEach([nil] + Design.Topic.allCases.map(Optional.some), id: \.self) { topic in
                    Button { filter = topic } label: {
                        Text(lang.tr(topic?.rawValue ?? "All")).font(.label(15)).padding(.horizontal, 19).frame(height: 44)
                            .foregroundStyle(filter == topic ? Color.ink : .white)
                            .background(filter == topic ? Color.action : Color.surface, in: Capsule())
                            .overlay(Capsule().strokeBorder(Color.white.opacity(0.095)))
                    }.accessibilityAddTraits(filter == topic ? .isSelected : [])
                }
            }
        }.scrollIndicators(.hidden)
    }

    @ViewBuilder private func catalog(_ designs: [Design], columns: Int, activity: Artwork.Activity) -> some View {
        if designs.isEmpty {
            ContentUnavailableView(lang.tr("No favorites yet"), systemImage: "heart", description: Text(lang.tr("Tap the heart on a picture to keep it here.")))
                .padding(.top, 70)
        } else {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 15), count: columns), spacing: 20) {
                ForEach(designs) { design in
                    DesignTile(design: design, coloring: activity == .coloring, onPaper: activity == .lesson && paperLibrary)
                }
            }
        }
    }

    private var tabs: some View {
        HStack(spacing: 0) {
            ForEach(StudioTab.allCases, id: \.self) { tab in
                let selected = book.tab == tab && !book.showFavorites
                Button {
                    book.tab = tab
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: tab.icon).symbolVariant(selected ? .fill : .none)
                            .font(.label(22, .medium)).frame(height: 27)
                        Text(lang.tr(tab.rawValue)).font(.label(12, .bold))
                    }
                    .foregroundStyle(selected ? .action : Color.muted)
                    .frame(maxWidth: .infinity).frame(height: 61).contentShape(Rectangle())
                }
                .accessibilityAddTraits(selected ? .isSelected : [])
            }
        }
        .frame(maxWidth: 680).padding(.vertical, 4).frame(maxWidth: .infinity)
        .background { Color.studio.ignoresSafeArea() }.overlay(alignment: .top) { Divider().opacity(0.55) }
    }
}

private struct DesignTile: View {
    @EnvironmentObject private var book: Sketchbook
    @Environment(\.locale) private var lang
    let design: Design
    let coloring: Bool
    let onPaper: Bool

    private var tilt: Double {
        switch design.id {
        case "rocket", "skate": 26
        case "sundae", "morpho": 9
        case "headphones", "kicks": -16
        default: 0
        }
    }

    var body: some View {
        let liked = book.favorites.contains(design.id)
        Button { book.start(coloring ? .coloring : .lesson, design, onPaper: onPaper) } label: {
            VStack(alignment: .leading, spacing: 8) {
                Color(rgb: design.paper).aspectRatio(1.13, contentMode: .fit)
                    .overlay {
                        Illustration(design: design, mode: coloring ? .coloring([:]) : .example)
                            .padding(6).rotationEffect(.degrees(tilt))
                        Image("Grain").resizable(resizingMode: .tile).opacity(0.48)
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                VStack(alignment: .leading, spacing: 3) {
                    Text(lang.tr(design.title)).font(.label(16, .bold)).lineLimit(2).minimumScaleFactor(0.78)
                    if let artist = design.artist {
                        Text(artist).font(.label(12)).foregroundStyle(Color.muted).lineLimit(1).minimumScaleFactor(0.75)
                    } else if !coloring {
                        Text(lang.tr("%d steps", design.steps.count)).font(.label(13, .medium)).foregroundStyle(Color.muted)
                    }
                }.padding(.leading, 1).padding(.trailing, 36)
                .frame(minHeight: 44, alignment: .leading)
            }
        }
        .accessibilityIdentifier("tile-\(design.id)")
        .overlay(alignment: .bottomTrailing) {
            Button {
                if liked { book.favorites.remove(design.id) } else { book.favorites.insert(design.id) }
            } label: {
                Image(systemName: liked ? "heart.fill" : "heart")
                    .font(.label(18, .medium)).foregroundStyle(liked ? Color.action : Color.muted)
                    .frame(width: 44, height: 44).contentShape(Rectangle())
                    .offset(x: 7)
            }
            .accessibilityLabel(lang.tr(liked ? "Remove %@ from favorites" : "Favorite %@", lang.tr(design.title)))
        }
    }
}
