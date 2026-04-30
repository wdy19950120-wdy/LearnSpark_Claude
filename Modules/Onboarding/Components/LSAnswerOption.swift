import SwiftUI

struct LSAnswerOption: View {
    let option: LSQuizOption
    let state: LSAnswerState
    let action: () -> Void

    private var strokeColor: Color {
        switch state {
        case .idle: return LSColors.cardStroke
        case .selected, .correct: return LSColors.accent
        case .wrong: return LSColors.danger
        }
    }

    private var labelColor: Color {
        switch state {
        case .idle: return LSColors.textSecondary
        case .selected, .correct: return LSColors.accent
        case .wrong: return LSColors.danger
        }
    }

    private var textColor: Color {
        switch state {
        case .idle: return LSColors.textPrimary
        case .selected, .correct: return LSColors.accent
        case .wrong: return LSColors.danger
        }
    }

    private var glowColor: Color {
        switch state {
        case .selected, .correct: return LSColors.accent
        case .wrong: return LSColors.danger
        case .idle: return .clear
        }
    }

    private var trailingIcon: (name: String, color: Color)? {
        switch state {
        case .correct: return ("checkmark", LSColors.accent)
        case .wrong:   return ("xmark", LSColors.danger)
        default:       return nil
        }
    }

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text(option.label)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(labelColor)
                    Spacer()
                    if let icon = trailingIcon {
                        Image(systemName: icon.name)
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(icon.color)
                    }
                }
                HStack {
                    Spacer()
                    Text(option.text)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(textColor)
                    Spacer()
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .frame(height: 70)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(LSColors.cardFill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .strokeBorder(strokeColor, lineWidth: state == .idle ? 1 : 1.5)
            )
            .lsGlow(color: glowColor, radius: 10, enabled: state != .idle)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        let q = LSOnboardingMockData.quizQuestions[0]
        VStack(spacing: 12) {
            LSAnswerOption(option: q.options[0], state: .idle) {}
            LSAnswerOption(option: q.options[1], state: .selected) {}
            LSAnswerOption(option: q.options[1], state: .correct) {}
            LSAnswerOption(option: q.options[2], state: .wrong) {}
        }
        .padding()
    }
}
