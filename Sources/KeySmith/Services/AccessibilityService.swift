import AppKit
import ApplicationServices
import Observation

@Observable
final class AccessibilityService {
    var appShortcuts: [Shortcut] = []
    var frontmostAppName: String?
    var isAccessibilityGranted: Bool = false
    var didFinishReading: Bool = false

    private var observer: NSObjectProtocol?

    func startObserving() {
        checkAccess()
        refreshFrontmostApp()

        observer = NSWorkspace.shared.notificationCenter.addObserver(
            forName: NSWorkspace.didActivateApplicationNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.checkAccess()
            self?.refreshFrontmostApp()
        }
    }

    func checkAccess() {
        isAccessibilityGranted = AXIsProcessTrusted()
    }

    func requestAccess() {
        let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue(): true] as CFDictionary
        AXIsProcessTrustedWithOptions(options)

        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] timer in
            if AXIsProcessTrusted() {
                self?.isAccessibilityGranted = true
                self?.refreshFrontmostApp()
                timer.invalidate()
            }
        }
    }

    func refreshFrontmostApp() {
        guard isAccessibilityGranted else { return }

        guard let app = NSWorkspace.shared.frontmostApplication else { return }

        // Skip our own app
        let myPid = ProcessInfo.processInfo.processIdentifier
        guard app.processIdentifier != myPid else { return }

        frontmostAppName = app.localizedName
        didFinishReading = false

        let pid = app.processIdentifier
        let name = app.localizedName ?? "App"

        Task.detached {
            let shortcuts = Self.readMenuShortcuts(pid: pid, appName: name)
            await MainActor.run { [weak self] in
                self?.appShortcuts = shortcuts
                self?.didFinishReading = true
            }
        }
    }

    // MARK: - AXUIElement Menu Traversal

    private static func readMenuShortcuts(pid: pid_t, appName: String) -> [Shortcut] {
        let appElement = AXUIElementCreateApplication(pid)
        var menuBarValue: CFTypeRef?
        let result = AXUIElementCopyAttributeValue(appElement, kAXMenuBarAttribute as CFString, &menuBarValue)
        guard result == .success else { return [] }

        let menuBar = menuBarValue as! AXUIElement
        var shortcuts: [Shortcut] = []

        // Menu bar contains top-level menu bar items (File, Edit, View, etc.)
        let menuBarItems = axChildren(of: menuBar)

        for menuBarItem in menuBarItems {
            let topTitle = axTitle(of: menuBarItem) ?? ""
            // Each menu bar item has one child: the actual menu
            let menus = axChildren(of: menuBarItem)
            for menu in menus {
                let menuItems = axChildren(of: menu)
                for menuItem in menuItems {
                    traverseMenuItem(menuItem, menuPath: topTitle, into: &shortcuts)
                }
            }
        }

        return shortcuts
    }

    private static func traverseMenuItem(_ item: AXUIElement, menuPath: String, into shortcuts: inout [Shortcut]) {
        let title = axTitle(of: item)

        // Check if this item has a submenu (child menu)
        let children = axChildren(of: item)
        if !children.isEmpty {
            let subMenuTitle = title ?? menuPath
            for child in children {
                // child is a submenu — get its items
                let subItems = axChildren(of: child)
                for subItem in subItems {
                    traverseMenuItem(subItem, menuPath: "\(menuPath) → \(subMenuTitle)", into: &shortcuts)
                }
            }
            return
        }

        // Leaf menu item — check for keyboard shortcut
        guard let title = title, !title.isEmpty, title != "-" else { return }

        var cmdCharValue: CFTypeRef?
        let cmdResult = AXUIElementCopyAttributeValue(item, kAXMenuItemCmdCharAttribute as CFString, &cmdCharValue)
        guard cmdResult == .success, let cmdChar = cmdCharValue as? String, !cmdChar.isEmpty else { return }

        var modValue: CFTypeRef?
        let modResult = AXUIElementCopyAttributeValue(item, kAXMenuItemCmdModifiersAttribute as CFString, &modValue)
        let modMask = modResult == .success ? (modValue as? Int ?? 0) : 0

        let modifiers = parseModifiers(mask: modMask)

        shortcuts.append(Shortcut(
            description: title,
            modifiers: modifiers,
            key: cmdChar,
            category: .app,
            group: menuPath
        ))
    }

    private static func parseModifiers(mask: Int) -> [Modifier] {
        // AX modifier constants:
        // kAXMenuItemModifierNoCommand = 1 << 0
        // kAXMenuItemModifierShift     = 1 << 1
        // kAXMenuItemModifierOption    = 1 << 2
        // kAXMenuItemModifierControl   = 1 << 3
        var mods: [Modifier] = []

        let noCommand = (mask & (1 << 0)) != 0
        if !noCommand {
            mods.append(.command)
        }
        if (mask & (1 << 1)) != 0 {
            mods.append(.shift)
        }
        if (mask & (1 << 2)) != 0 {
            mods.append(.option)
        }
        if (mask & (1 << 3)) != 0 {
            mods.append(.control)
        }

        return mods
    }

    // MARK: - AX Helpers

    private static func axChildren(of element: AXUIElement) -> [AXUIElement] {
        var value: CFTypeRef?
        let result = AXUIElementCopyAttributeValue(element, kAXChildrenAttribute as CFString, &value)
        guard result == .success, let children = value as? [AXUIElement] else { return [] }
        return children
    }

    private static func axTitle(of element: AXUIElement) -> String? {
        var value: CFTypeRef?
        let result = AXUIElementCopyAttributeValue(element, kAXTitleAttribute as CFString, &value)
        guard result == .success else { return nil }
        return value as? String
    }
}
