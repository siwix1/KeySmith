import SwiftUI

struct ShortcutListView: View {
    let shortcuts: [Shortcut]
    let searchText: String

    private var filtered: [Shortcut] {
        if searchText.isEmpty { return shortcuts }
        let query = searchText.lowercased()
        return shortcuts.filter { $0.searchableText.contains(query) }
    }

    private var grouped: [(String, [Shortcut])] {
        let dict = Dictionary(grouping: filtered, by: \.group)
        let order = filtered.map(\.group).uniqued()
        return order.map { ($0, dict[$0] ?? []) }
    }

    var body: some View {
        if filtered.isEmpty {
            ContentUnavailableView.search(text: searchText)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0) {
                    ForEach(grouped, id: \.0) { group, items in
                        if !group.isEmpty {
                            Text(group)
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundStyle(.secondary)
                                .textCase(.uppercase)
                                .padding(.top, 12)
                                .padding(.bottom, 4)
                                .padding(.horizontal, 4)
                        }

                        ForEach(items) { shortcut in
                            ShortcutRowView(shortcut: shortcut)
                                .padding(.horizontal, 4)
                        }
                    }
                }
                .padding(.horizontal, 8)
                .padding(.bottom, 8)
            }
        }
    }
}

// Simple Array extension
extension Array where Element: Hashable {
    func uniqued() -> [Element] {
        var seen = Set<Element>()
        return filter { seen.insert($0).inserted }
    }
}
