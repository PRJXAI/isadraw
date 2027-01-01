import SwiftUI

enum AppLanguage: String {
    case system, it, en

    func locale(preferences: [String] = Locale.preferredLanguages) -> Locale {
        if self != .system { return Locale(identifier: rawValue) }
        let language = Bundle.preferredLocalizations(from: ["en", "it"], forPreferences: preferences).first
        return Locale(identifier: language ?? "en")
    }
}

extension Locale {
    // Runtime strings (prompts, titles, PDF text) must use the same language as
    // SwiftUI, including when it differs from the device's preferred language.
    private static let italian = Bundle.main.url(forResource: "it", withExtension: "lproj").flatMap(Bundle.init(url:))

    func tr(_ key: String, _ arguments: CVarArg...) -> String {
        let text = language.languageCode?.identifier == "it"
            ? Self.italian?.localizedString(forKey: key, value: key, table: nil) ?? key : key
        return arguments.isEmpty ? text : String(format: text, locale: self, arguments: arguments)
    }
}

struct LanguagePicker: View {
    @AppStorage("language") private var selection = AppLanguage.system
    @Environment(\.locale) private var lang

    var body: some View {
        Menu {
            Picker(lang.tr("Language"), selection: $selection) {
                Text(lang.tr("System")).tag(AppLanguage.system)
                Text(verbatim: "Italiano").tag(AppLanguage.it)
                Text(verbatim: "English").tag(AppLanguage.en)
            }
        } label: { CircleIcon(symbol: "globe") }
        .accessibilityLabel(lang.tr("Language"))
        .accessibilityIdentifier("language")
    }
}
