import SwiftUI

struct LSQuizQuestionScreen: View {
    @ObservedObject var viewModel: LSOnboardingViewModel

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 2)

    var body: some View {
        ZStack {
            LSColors.background.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 0) {
                topBar
                Spacer(minLength: 14)
                LSQuizProgressHeader(
                    currentIndex: viewModel.currentQuestionIndex,
                    total: viewModel.questions.count
                )
                Spacer(minLength: 14)
                Text(viewModel.currentQuestion.prompt)
                    .font(.system(size: 19, weight: .bold))
                    .foregroundStyle(LSColors.textPrimary)
                Spacer(minLength: 12)
                LSQuestionCard(question: viewModel.currentQuestion)
                Spacer(minLength: 14)
                answerGrid
                Spacer(minLength: 14)
                bottomSection
            }
            .padding(.horizontal, 20)
            .padding(.top, 6)
            .padding(.bottom, 8)
        }
        .animation(.easeInOut(duration: 0.2), value: viewModel.hasChecked)
    }

    private var topBar: some View {
        HStack(spacing: 12) {
            LSBackButton { viewModel.goBack() }
            LSSegmentedProgressBar(totalSegments: 5, activeIndex: 1)
                .padding(.trailing, 16)
        }
    }

    private var answerGrid: some View {
        LazyVGrid(columns: columns, spacing: 10) {
            ForEach(viewModel.currentQuestion.options) { option in
                LSAnswerOption(
                    option: option,
                    state: viewModel.answerState(for: option)
                ) {
                    viewModel.selectOption(option.id)
                }
            }
        }
    }

    @ViewBuilder
    private var bottomSection: some View {
        if viewModel.hasChecked {
            feedbackBanner
        } else {
            LSPrimaryButton(
                title: "检验答案",
                trailingChevron: false,
                isEnabled: viewModel.canCheckAnswer
            ) {
                viewModel.checkAnswer()
            }
        }
    }

    @ViewBuilder
    private var feedbackBanner: some View {
        let isLast = viewModel.isLastQuestion
        let buttonTitle = isLast ? "继续" : "下一题"
        if viewModel.isAnswerCorrect {
            LSFeedbackBanner(
                kind: .correct,
                correctAnswerLabel: nil,
                correctAnswerText: nil,
                buttonTitle: buttonTitle
            ) {
                handleBannerTap(isLast: isLast)
            }
        } else {
            let correct = viewModel.currentQuestion.options.first {
                $0.id == viewModel.currentQuestion.correctOptionID
            }
            LSFeedbackBanner(
                kind: .wrong,
                correctAnswerLabel: correct?.label,
                correctAnswerText: correct?.text,
                buttonTitle: buttonTitle
            ) {
                handleBannerTap(isLast: isLast)
            }
        }
    }

    private func handleBannerTap(isLast: Bool) {
        if isLast {
            if viewModel.quizCompleted {
                viewModel.continueFromQuiz()
            } else {
                viewModel.quizCompleted = true
                viewModel.continueFromQuiz()
            }
        } else {
            viewModel.goToNextQuestion()
        }
    }
}

#Preview("未选") {
    let vm = LSOnboardingViewModel()
    vm.step = .quiz
    return LSQuizQuestionScreen(viewModel: vm).preferredColorScheme(.dark)
}

#Preview("已选") {
    let vm = LSOnboardingViewModel()
    vm.step = .quiz
    vm.selectedOptionID = "b"
    return LSQuizQuestionScreen(viewModel: vm).preferredColorScheme(.dark)
}

#Preview("正确") {
    let vm = LSOnboardingViewModel()
    vm.step = .quiz
    vm.selectedOptionID = "b"
    vm.hasChecked = true
    return LSQuizQuestionScreen(viewModel: vm).preferredColorScheme(.dark)
}

#Preview("错误") {
    let vm = LSOnboardingViewModel()
    vm.step = .quiz
    vm.selectedOptionID = "c"
    vm.hasChecked = true
    return LSQuizQuestionScreen(viewModel: vm).preferredColorScheme(.dark)
}
