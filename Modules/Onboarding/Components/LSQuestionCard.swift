import SwiftUI

struct LSQuestionCard: View {
    let question: LSQuizQuestion

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text(question.partOfSpeech)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(LSColors.textSecondary)
                Spacer()
                Text(question.direction)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(LSColors.textSecondary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(
                        Capsule().fill(LSColors.cardFillElevated)
                    )
            }

            Text(question.word)
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(LSColors.textPrimary)

            Text(question.exampleSentence)
                .font(.system(size: 15))
                .foregroundStyle(LSColors.textSecondary)
                .padding(.bottom, 4)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(LSColors.cardFill)
        )
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        LSQuestionCard(question: LSOnboardingMockData.quizQuestions[0])
            .padding()
    }
}
