import SwiftUI

struct PopoverContentView: View {
    @State private var searchText = ""
    @State private var selectedTab: ShortcutCategory = .system
    @State private var accessibilityService = AccessibilityService()
    @FocusState private var searchFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Image(systemName: "keyboard")
                    .foregroundStyle(.secondary)
                Text("KeySmith")
                    .font(.system(size: 14, weight: .semibold))
                Spacer()
                if let appName = accessibilityService.frontmostAppName, selectedTab == .app {
                    Text(appName)
                        .font(.system(size: 11))
                        .foregroundStyle(.tertiary)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 8)

            // Search
            HStack(spacing: 6) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.tertiary)
                    .font(.system(size: 12))
                TextField("Search shortcuts...", text: $searchText)
                    .textFieldStyle(.plain)
                    .font(.system(size: 13))
                    .focused($searchFocused)
                if !searchText.isEmpty {
                    Button {
                        searchText = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.tertiary)
                            .font(.system(size: 12))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(8)
            .background(.quaternary)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .padding(.horizontal, 12)
            .padding(.bottom, 8)

            // Tabs
            Picker("Category", selection: $selectedTab) {
                ForEach(ShortcutCategory.allCases) { cat in
                    Label(cat.rawValue, systemImage: cat.icon)
                        .tag(cat)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 12)
            .padding(.bottom, 4)

            Divider()

            // Content
            switch selectedTab {
            case .system:
                ShortcutListView(shortcuts: SystemShortcuts.all, searchText: searchText)
            case .app:
                appShortcutsContent
            case .terminal:
                ShortcutListView(shortcuts: TerminalCommands.all, searchText: searchText)
            case .javascript:
                ShortcutListView(shortcuts: JavaScriptCommands.all, searchText: searchText)
            }
        }
        .onAppear {
            searchFocused = true
            accessibilityService.startObserving()
        }
    }

    @ViewBuilder
    private var appShortcutsContent: some View {
        if !accessibilityService.isAccessibilityGranted {
            VStack(spacing: 12) {
                Image(systemName: "lock.shield")
                    .font(.system(size: 32))
                    .foregroundStyle(.secondary)
                Text("Accessibility Access Required")
                    .font(.system(size: 14, weight: .medium))
                Text("KeySmith needs accessibility permission to read keyboard shortcuts from other apps.")
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                Button("Open System Settings") {
                    accessibilityService.requestAccess()
                }
                .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else if !accessibilityService.didFinishReading {
            VStack(spacing: 8) {
                ProgressView()
                Text("Reading shortcuts...")
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else if accessibilityService.appShortcuts.isEmpty {
            VStack(spacing: 8) {
                Image(systemName: "keyboard.badge.ellipsis")
                    .font(.system(size: 28))
                    .foregroundStyle(.secondary)
                Text("No shortcuts found")
                    .font(.system(size: 13, weight: .medium))
                Text("The active app has no menu bar shortcuts, or switch to another app and reopen KeySmith.")
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                Button("Refresh") {
                    accessibilityService.refreshFrontmostApp()
                }
                .buttonStyle(.bordered)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            ShortcutListView(shortcuts: accessibilityService.appShortcuts, searchText: searchText)
        }
    }
}
