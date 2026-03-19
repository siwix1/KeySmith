import SwiftUI

struct ShortcutRowView: View {
    let shortcut: Shortcut

    var body: some View {
        HStack {
            Text(shortcut.description)
                .font(.system(size: 13))
                .lineLimit(1)

            Spacer()

            if let combo = shortcut.keyCombo {
                KeyComboView(combo: combo)
            } else if let command = shortcut.command {
                CommandView(command: command)
            }
        }
        .padding(.vertical, 2)
        .contentShape(Rectangle())
    }
}
