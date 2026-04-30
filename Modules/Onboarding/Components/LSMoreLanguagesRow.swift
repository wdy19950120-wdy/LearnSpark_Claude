import SwiftUI

struct LSMoreLanguagesRow: View {
    let pickedLanguage: LSLanguage?
    let openPicker: () -> Void

    var body: some View {
        Button(action: openPicker) {
            HStack(spacing: 12) {
                if let language = pickedLanguage {
                    Text(language.flag)
                        .font(.system(size: 22))
                    Text(language.name)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(LSColors.textPrimary)
                    Spacer()
                    Text("更换")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(LSColors.textSecondary)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 6)
                        .background(
                            Capsule().strokeBorder(LSColors.cardStroke, lineWidth: 1)
                        )
                } else {
                    ZStack {
                        Circle()
                            .fill(LSColors.cardFillElevated)
                            .frame(width: 32, height: 32)
                        Image(systemName: "globe")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(LSColors.textSecondary)
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        Text("更多语言")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(LSColors.textPrimary)
                        Text("40+ 种语言可选")
                            .font(.system(size: 12))
                            .foregroundStyle(LSColors.textTertiary)
                    }
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(LSColors.textSecondary)
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 64)
            .lsCard(isSelected: pickedLanguage != nil)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        VStack(spacing: 16) {
            LSMoreLanguagesRow(pickedLanguage: nil) {}
            LSMoreLanguagesRow(
                pickedLanguage: LSOnboardingMockData.extraNativeLanguages[4]
            ) {}
        }
        .padding()
    }
}
