import SwiftUI

struct LSMoreLanguagesSheet: View {
    let languages: [LSLanguage]
    let selectedLanguage: LSLanguage?
    let onSelect: (LSLanguage) -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            LSColors.background.ignoresSafeArea()
            VStack(spacing: 0) {
                header
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 12) {
                        ForEach(languages) { language in
                            row(for: language)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 24)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            Text("选择母语")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(LSColors.textPrimary)
            Spacer()
            Button(action: { dismiss() }) {
                Image(systemName: "xmark")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(LSColors.textPrimary)
                    .frame(width: 32, height: 32)
                    .background(Circle().fill(LSColors.cardFillElevated))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 16)
    }

    private func row(for language: LSLanguage) -> some View {
        let isSelected = selectedLanguage?.id == language.id
        return Button(action: { onSelect(language) }) {
            HStack(spacing: 14) {
                Text(language.flag)
                    .font(.system(size: 26))
                VStack(alignment: .leading, spacing: 2) {
                    Text(language.name)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(LSColors.textPrimary)
                    Text(language.englishName)
                        .font(.system(size: 13))
                        .foregroundStyle(LSColors.textTertiary)
                }
                Spacer()
                if isSelected {
                    ZStack {
                        Circle().fill(LSColors.accent).frame(width: 22, height: 22)
                        Image(systemName: "checkmark")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundStyle(.white)
                    }
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 64)
            .lsCard(isSelected: isSelected, cornerRadius: 14)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    LSMoreLanguagesSheet(
        languages: LSOnboardingMockData.extraNativeLanguages,
        selectedLanguage: LSOnboardingMockData.extraNativeLanguages.first
    ) { _ in }
}
