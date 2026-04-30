import SwiftUI

struct LSOnboardingFlowContainer: View {
    @StateObject private var viewModel = LSOnboardingViewModel()

    var body: some View {
        ZStack {
            LSColors.background.ignoresSafeArea()
            currentScreen
                .transition(.opacity.combined(with: .move(edge: .trailing)))
        }
        .preferredColorScheme(.dark)
        .animation(.easeInOut(duration: 0.25), value: viewModel.step)
    }

    @ViewBuilder
    private var currentScreen: some View {
        switch viewModel.step {
        case .languageSelection:
            LSLanguageSelectionScreen(viewModel: viewModel)
        case .goalSelection:
            LSGoalSelectionScreen(viewModel: viewModel)
        case .quizIntro:
            LSQuizIntroScreen(viewModel: viewModel)
        case .quiz:
            LSQuizQuestionScreen(viewModel: viewModel)
        case .currentLevel:
            LSCurrentLevelScreen(viewModel: viewModel)
        }
    }
}

#Preview {
    LSOnboardingFlowContainer()
}
