import SwiftUI

struct LSGoalSelectionScreen: View {
    @ObservedObject var viewModel: LSOnboardingViewModel

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 2)

    private var learnLanguageName: String {
        viewModel.learnLanguages.first { $0.id == viewModel.selectedLearnLanguageID }?.name ?? "英语"
    }

    var body: some View {
        ZStack {
            LSColors.background.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 0) {
                topBar
                Spacer(minLength: 16)
                titleBlock
                Spacer(minLength: 18)
                goalGrid
                Spacer(minLength: 16)
                LSPrimaryButton(
                    title: "继续",
                    isEnabled: viewModel.canContinueGoal
                ) {
                    viewModel.continueFromGoal()
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 6)
            .padding(.bottom, 8)
        }
    }

    private var topBar: some View {
        HStack(spacing: 12) {
            LSBackButton { viewModel.goBack() }
            LSSegmentedProgressBar(totalSegments: 5, activeIndex: 0)
                .padding(.trailing, 16)
        }
    }

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("你学习\(learnLanguageName)的目标是？")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(LSColors.textPrimary)
            Text("我们将为你个性化定制学习旅程")
                .font(.system(size: 14))
                .foregroundStyle(LSColors.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var goalGrid: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(viewModel.goals) { goal in
                LSGoalCard(
                    goal: goal,
                    isSelected: viewModel.selectedGoalIDs.contains(goal.id)
                ) {
                    viewModel.toggleGoal(goal.id)
                }
                .frame(height: 108)
            }
        }
    }
}

#Preview {
    let vm = LSOnboardingViewModel()
    vm.selectedLearnLanguageID = "en"
    vm.step = .goalSelection
    return LSGoalSelectionScreen(viewModel: vm)
        .preferredColorScheme(.dark)
}
