import SwiftUI

enum LSPrimaryButtonStyle {
    case primary
    case danger
}

struct LSPrimaryButton: View {
    let title: String
    var trailingChevron: Bool = true
    var isEnabled: Bool = true
    var style: LSPrimaryButtonStyle = .primary
    let action: () -> Void

    private var fillColor: Color {
        switch style {
        case .primary:
            return isEnabled ? LSColors.accent : LSColors.accentMuted.opacity(0.55)
        case .danger:
            return Color.clear
        }
    }

    private var strokeColor: Color {
        switch style {
        case .primary: return .clear
        case .danger:  return LSColors.danger
        }
    }

    private var foregroundColor: Color {
        switch style {
        case .primary: return isEnabled ? .white : LSColors.textDisabled
        case .danger:  return LSColors.danger
        }
    }

    private var glowColor: Color {
        switch style {
        case .primary: return LSColors.accent
        case .danger:  return LSColors.danger
        }
    }

    var body: some View {
        Button(action: { if isEnabled { action() } }) {
            HStack(spacing: 6) {
                Text(title)
                    .font(.system(size: 17, weight: .semibold))
                if trailingChevron {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 13, weight: .semibold))
                }
            }
            .foregroundStyle(foregroundColor)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(
                Capsule().fill(fillColor)
            )
            .overlay(
                Capsule().strokeBorder(strokeColor, lineWidth: 1.5)
            )
            .lsGlow(color: glowColor, radius: 22, enabled: true)
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
        .opacity(isEnabled ? 1 : 0.6)
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        VStack(spacing: 24) {
            LSPrimaryButton(title: "继续") {}
            LSPrimaryButton(title: "继续", isEnabled: false) {}
            LSPrimaryButton(title: "下一题", trailingChevron: false, style: .danger) {}
        }
        .padding()
    }
}
