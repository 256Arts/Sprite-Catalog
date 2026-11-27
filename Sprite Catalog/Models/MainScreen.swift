import SwiftUI

enum MainScreen: Hashable, Identifiable {
    case browse, fonts, palettes, myPalettes, imports, category(SpriteSet.Tag), collection(SpriteCollection)

    var id: String {
        switch self {
        case .browse:
            "browse"
        case .fonts:
            "fonts"
        case .palettes:
            "palettes"
        case .myPalettes:
            "myPalettes"
        case .imports:
            "imports"
        case .category(let tag):
            tag.rawValue
        case .collection(let collection):
            "collection-" + collection.title
        }
    }
}

extension MainScreen {

    /// Maps an `appstoreevent` universal link's `destination` query item to the screen it opens.
    /// Allowlisted and kept in sync with the canonical link documented in `AGENTS.md`.
    static func appStoreEventDestination(_ id: String) -> MainScreen? {
        switch id {
        case "myCollection":
            .collection(.myCollection)
        case "palettes":
            .palettes
        case "fonts":
            .fonts
        default:
            nil
        }
    }

}
