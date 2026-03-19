import Foundation

enum Modifier: String {
    case command = "⌘"
    case shift = "⇧"
    case option = "⌥"
    case control = "⌃"
    case globe = "🌐"
}

struct KeyCombo {
    let modifiers: [Modifier]
    let key: String

    var displayString: String {
        let mods = modifiers.map(\.rawValue).joined()
        return "\(mods)\(key)"
    }
}

struct Shortcut: Identifiable {
    let id = UUID()
    let description: String
    let keyCombo: KeyCombo?
    let command: String?
    let category: ShortcutCategory
    let group: String

    init(description: String, modifiers: [Modifier] = [], key: String = "", category: ShortcutCategory = .system, group: String = "") {
        self.description = description
        self.keyCombo = modifiers.isEmpty && key.isEmpty ? nil : KeyCombo(modifiers: modifiers, key: key)
        self.command = nil
        self.category = category
        self.group = group
    }

    init(command: String, description: String, group: String = "") {
        self.description = description
        self.keyCombo = nil
        self.command = command
        self.category = .terminal
        self.group = group
    }

    var searchableText: String {
        let combo = keyCombo?.displayString ?? ""
        let cmd = command ?? ""
        return "\(description) \(combo) \(cmd) \(group)".lowercased()
    }
}
