import Foundation

/// MemoLine follows the first language selected in macOS. Chinese users get
/// Simplified Chinese; every other locale falls back to English so the app is
/// immediately usable worldwide without loading a resource bundle at runtime.
public enum MemoLineLanguage: String {
    case simplifiedChinese = "zh-Hans"
    case english = "en"

    public static var current: MemoLineLanguage {
        resolve(preferredLanguages: Locale.preferredLanguages)
    }

    public static func resolve(preferredLanguages: [String]) -> MemoLineLanguage {
        let preferred = preferredLanguages.first?.lowercased() ?? "en"
        return preferred.hasPrefix("zh") ? .simplifiedChinese : .english
    }
}

@inline(__always)
public func tr(_ chinese: String, _ english: String) -> String {
    MemoLineLanguage.current == .simplifiedChinese ? chinese : english
}
