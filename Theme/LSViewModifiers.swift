import SwiftUI

struct LSGlowModifier: ViewModifier {
    var color: Color = LSColors.accent
    var radius: CGFloat = 16
    var enabled: Bool = true

    func body(content: Content) -> some View {
        content
            .shadow(color: enabled ? color.opacity(0.55) : .clear, radius: radius)
            .shadow(color: enabled ? color.opacity(0.35) : .clear, radius: radius * 1.6)
    }
}

extension View {
    func lsGlow(color: Color = LSColors.accent, radius: CGFloat = 16, enabled: Bool = true) -> some View {
        modifier(LSGlowModifier(color: color, radius: radius, enabled: enabled))
    }
}

struct LSCardBackground: ViewModifier {
    var isSelected: Bool = false
    var strokeColor: Color = LSColors.accent
    var fill: Color = LSColors.cardFill
    var cornerRadius: CGFloat = 16

    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(fill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(
                        isSelected ? strokeColor : LSColors.cardStroke,
                        lineWidth: isSelected ? 1.5 : 1
                    )
            )
            .lsGlow(color: strokeColor, radius: 10, enabled: isSelected)
    }
}

extension View {
    func lsCard(isSelected: Bool = false,
                strokeColor: Color = LSColors.accent,
                fill: Color = LSColors.cardFill,
                cornerRadius: CGFloat = 16) -> some View {
        modifier(LSCardBackground(
            isSelected: isSelected,
            strokeColor: strokeColor,
            fill: fill,
            cornerRadius: cornerRadius
        ))
    }
}
