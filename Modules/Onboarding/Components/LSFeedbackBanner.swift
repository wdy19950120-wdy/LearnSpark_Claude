import SwiftUI

enum LSFeedbackKind {
    case correct
    case wrong
}

struct LSFeedbackBanner: View {
    let kind: LSFeedbackKind
    let correctAnswerLabel: String?
    let correctAnswerText: String?
    let buttonTitle: String
    let action: () -> Void

    private var accentColor: Color {
        kind == .correct ? LSColors.accent : LSColors.danger
    }

    private var headerIcon: String { kind == .correct ? "✅" : "❌" }
    private var headerText: String { kind == .correct ? "太棒了，正确" : "不正确" }

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(spacing: 8) {
                Text(headerIcon)
                    .font(.system(size: 18))
                Text(headerText)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(accentColor)
            }

            if kind == .wrong, let label = correctAnswerLabel, let text = correctAnswerText {
                VStack(alignment: .leading, spacing: 4) {
                    Text("正确答案：")
                        .font(.system(size: 14))
                        .foregroundStyle(LSColors.textSecondary)
                    Text("\(label)、\(text)")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(LSColors.textPrimary)
                }
            }

            LSPrimaryButton(
                title: buttonTitle,
                trailingChevron: false,
                style: kind == .correct ? .primary : .danger,
                action: action
            )
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(LSColors.cardFillElevated)
        )
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        VStack(spacing: 16) {
            LSFeedbackBanner(
                kind: .correct,
                correctAnswerLabel: nil,
                correctAnswerText: nil,
                buttonTitle: "下一题"
            ) {}
            LSFeedbackBanner(
                kind: .wrong,
                correctAnswerLabel: "B",
                correctAnswerText: "放弃",
                buttonTitle: "下一题"
            ) {}
        }
        .padding()
    }
}
