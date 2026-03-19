import SwiftUI

enum ShortcutCategory: String, CaseIterable, Identifiable {
    case system = "System"
    case app = "App"
    case terminal = "Terminal"
    case javascript = "JS Console"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .system: "desktopcomputer"
        case .app: "app.badge.checkmark"
        case .terminal: "terminal"
        case .javascript: "safari"
        }
    }
}
