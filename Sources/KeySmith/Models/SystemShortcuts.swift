import Foundation

enum SystemShortcuts {
    static let all: [Shortcut] = missionControl + spotlight + screenshots + finder + windowManagement + textEditing + general

    // MARK: - Mission Control

    static let missionControl: [Shortcut] = [
        Shortcut(description: "Mission Control", modifiers: [.control], key: "↑", group: "Mission Control"),
        Shortcut(description: "Application windows", modifiers: [.control], key: "↓", group: "Mission Control"),
        Shortcut(description: "Move left a space", modifiers: [.control], key: "←", group: "Mission Control"),
        Shortcut(description: "Move right a space", modifiers: [.control], key: "→", group: "Mission Control"),
        Shortcut(description: "Show Desktop", key: "F11", group: "Mission Control"),
        Shortcut(description: "Show Notification Center", modifiers: [.command], key: "N", group: "Mission Control"),
    ]

    // MARK: - Spotlight

    static let spotlight: [Shortcut] = [
        Shortcut(description: "Open Spotlight", modifiers: [.command], key: "Space", group: "Spotlight"),
        Shortcut(description: "Open Finder search", modifiers: [.command, .option], key: "Space", group: "Spotlight"),
    ]

    // MARK: - Screenshots

    static let screenshots: [Shortcut] = [
        Shortcut(description: "Screenshot entire screen", modifiers: [.command, .shift], key: "3", group: "Screenshots"),
        Shortcut(description: "Screenshot selection", modifiers: [.command, .shift], key: "4", group: "Screenshots"),
        Shortcut(description: "Screenshot toolbar", modifiers: [.command, .shift], key: "5", group: "Screenshots"),
        Shortcut(description: "Screenshot window", modifiers: [.command, .shift], key: "4 + Space", group: "Screenshots"),
        Shortcut(description: "Screenshot to clipboard", modifiers: [.command, .shift, .control], key: "4", group: "Screenshots"),
    ]

    // MARK: - Finder

    static let finder: [Shortcut] = [
        Shortcut(description: "New Finder window", modifiers: [.command], key: "N", group: "Finder"),
        Shortcut(description: "New folder", modifiers: [.command, .shift], key: "N", group: "Finder"),
        Shortcut(description: "Move to Trash", modifiers: [.command], key: "⌫", group: "Finder"),
        Shortcut(description: "Empty Trash", modifiers: [.command, .shift], key: "⌫", group: "Finder"),
        Shortcut(description: "Get Info", modifiers: [.command], key: "I", group: "Finder"),
        Shortcut(description: "Quick Look preview", key: "Space", group: "Finder"),
        Shortcut(description: "Go to folder", modifiers: [.command, .shift], key: "G", group: "Finder"),
        Shortcut(description: "Show/hide hidden files", modifiers: [.command, .shift], key: ".", group: "Finder"),
        Shortcut(description: "Open Downloads", modifiers: [.command, .option], key: "L", group: "Finder"),
        Shortcut(description: "Open Home folder", modifiers: [.command, .shift], key: "H", group: "Finder"),
    ]

    // MARK: - Window Management

    static let windowManagement: [Shortcut] = [
        Shortcut(description: "Minimize window", modifiers: [.command], key: "M", group: "Windows"),
        Shortcut(description: "Hide app", modifiers: [.command], key: "H", group: "Windows"),
        Shortcut(description: "Hide others", modifiers: [.command, .option], key: "H", group: "Windows"),
        Shortcut(description: "Close window", modifiers: [.command], key: "W", group: "Windows"),
        Shortcut(description: "Quit app", modifiers: [.command], key: "Q", group: "Windows"),
        Shortcut(description: "Force quit", modifiers: [.command, .option], key: "Esc", group: "Windows"),
        Shortcut(description: "Switch apps", modifiers: [.command], key: "Tab", group: "Windows"),
        Shortcut(description: "Cycle app windows", modifiers: [.command], key: "`", group: "Windows"),
        Shortcut(description: "Full screen", modifiers: [.control, .command], key: "F", group: "Windows"),
        Shortcut(description: "Tile left", modifiers: [.globe], key: "←", group: "Windows"),
        Shortcut(description: "Tile right", modifiers: [.globe], key: "→", group: "Windows"),
        Shortcut(description: "Maximize", modifiers: [.globe], key: "↑", group: "Windows"),
        Shortcut(description: "New tab", modifiers: [.command], key: "T", group: "Windows"),
        Shortcut(description: "Next tab", modifiers: [.control], key: "Tab", group: "Windows"),
        Shortcut(description: "Previous tab", modifiers: [.control, .shift], key: "Tab", group: "Windows"),
    ]

    // MARK: - Text Editing

    static let textEditing: [Shortcut] = [
        Shortcut(description: "Select all", modifiers: [.command], key: "A", group: "Text Editing"),
        Shortcut(description: "Copy", modifiers: [.command], key: "C", group: "Text Editing"),
        Shortcut(description: "Paste", modifiers: [.command], key: "V", group: "Text Editing"),
        Shortcut(description: "Cut", modifiers: [.command], key: "X", group: "Text Editing"),
        Shortcut(description: "Undo", modifiers: [.command], key: "Z", group: "Text Editing"),
        Shortcut(description: "Redo", modifiers: [.command, .shift], key: "Z", group: "Text Editing"),
        Shortcut(description: "Find", modifiers: [.command], key: "F", group: "Text Editing"),
        Shortcut(description: "Find & replace", modifiers: [.command, .option], key: "F", group: "Text Editing"),
        Shortcut(description: "Jump to line start", modifiers: [.command], key: "←", group: "Text Editing"),
        Shortcut(description: "Jump to line end", modifiers: [.command], key: "→", group: "Text Editing"),
        Shortcut(description: "Jump to doc start", modifiers: [.command], key: "↑", group: "Text Editing"),
        Shortcut(description: "Jump to doc end", modifiers: [.command], key: "↓", group: "Text Editing"),
        Shortcut(description: "Jump word left", modifiers: [.option], key: "←", group: "Text Editing"),
        Shortcut(description: "Jump word right", modifiers: [.option], key: "→", group: "Text Editing"),
        Shortcut(description: "Delete word", modifiers: [.option], key: "⌫", group: "Text Editing"),
        Shortcut(description: "Delete to line start", modifiers: [.command], key: "⌫", group: "Text Editing"),
        Shortcut(description: "Emoji picker", modifiers: [.command, .control], key: "Space", group: "Text Editing"),
    ]

    // MARK: - General

    static let general: [Shortcut] = [
        Shortcut(description: "Open Preferences", modifiers: [.command], key: ",", group: "General"),
        Shortcut(description: "Print", modifiers: [.command], key: "P", group: "General"),
        Shortcut(description: "Save", modifiers: [.command], key: "S", group: "General"),
        Shortcut(description: "Save As", modifiers: [.command, .shift], key: "S", group: "General"),
        Shortcut(description: "Open", modifiers: [.command], key: "O", group: "General"),
        Shortcut(description: "Lock screen", modifiers: [.control, .command], key: "Q", group: "General"),
        Shortcut(description: "Log out", modifiers: [.command, .shift], key: "Q", group: "General"),
        Shortcut(description: "Open System Settings", modifiers: [.command], key: ",", group: "General"),
    ]
}
