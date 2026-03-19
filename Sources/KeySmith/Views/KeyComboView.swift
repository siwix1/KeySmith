import SwiftUI

struct KeyCapsuleView: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 12, weight: .medium, design: .rounded))
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(.quaternary)
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

struct KeyComboView: View {
    let combo: KeyCombo

    var body: some View {
        HStack(spacing: 2) {
            ForEach(combo.modifiers, id: \.rawValue) { mod in
                KeyCapsuleView(text: mod.rawValue)
            }
            KeyCapsuleView(text: combo.key)
        }
    }
}

struct CommandView: View {
    let command: String

    var body: some View {
        Text(command)
            .font(.system(size: 11, weight: .medium, design: .monospaced))
            .foregroundStyle(.secondary)
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(.quaternary)
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}
