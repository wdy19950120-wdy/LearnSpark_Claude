import SwiftUI

struct LSLanguageCard: View {
    let language: LSLanguage
    let isSelected: Bool
    var compact: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: compact ? 4 : 8) {
                Text(language.flag)
                    .font(.system(size: compact ? 26 : 30))
                Text(language.name)
                    .font(.system(size: compact ? 13 : 14, weight: .medium))
                    .foregroundStyle(isSelected ? LSColors.accent : LSColors.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }
            .frame(maxWidth: .infinity)
            .frame(height: compact ? 70 : 82)
            .lsCard(isSelected: isSelected)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        HStack(spacing: 12) {
            LSLanguageCard(
                language: LSOnboardingMockData.primaryLearnLanguages[0],
                isSelected: true
            ) {}
            LSLanguageCard(
                language: LSOnboardingMockData.primaryLearnLanguages[1],
                isSelected: false
            ) {}
        }
        .padding()
    }
}
