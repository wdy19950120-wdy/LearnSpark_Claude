import SwiftUI

struct LSQuizIntroScreen: View {
    @ObservedObject var viewModel: LSOnboardingViewModel

    private var learnLanguageName: String {
        viewModel.learnLanguages.first { $0.id == viewModel.selectedLearnLanguageID }?.name ?? "英语"
    }

    var body: some View {
        ZStack {
            LSColors.background.ignoresSafeArea()
            VStack(spacing: 0) {
                topBar
                Spacer()
                LSOwlMascot(size: 120)
                Spacer().frame(height: 24)
                VStack(spacing: 12) {
                    Text("来做几道测试题")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(LSColors.textPrimary)
                    Text("评估你的 \(learnLanguageName) 水平")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(LSColors.textPrimary)
                    VStack(spacing: 4) {
                        Text("只需完成 \(viewModel.questions.count) 道题，约 3 分钟完成。")
                        Text("结果将帮助我们为你匹配最合适的学习内容")
                    }
                    .font(.system(size: 14))
                    .foregroundStyle(LSColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.top, 4)
                }
                Spacer()
                HStack(spacing: 6) {
                    Text("不影响最终学习体验，轻松答就好")
                        .font(.system(size: 13))
                        .foregroundStyle(LSColors.textSecondary)
                    Text("✌️").font(.system(size: 14))
                }
                .padding(.bottom, 16)
                LSPrimaryButton(title: "开始测试", trailingChevron: false) {
                    viewModel.startQuiz()
                }
                .padding(.bottom, 8)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
        }
    }

    private var topBar: some View {
        HStack(spacing: 12) {
            LSBackButton { viewModel.goBack() }
            LSSegmentedProgressBar(totalSegments: 5, activeIndex: 0)
                .padding(.trailing, 16)
        }
    }
}

#Preview {
    let vm = LSOnboardingViewModel()
    vm.selectedLearnLanguageID = "en"
    vm.step = .quizIntro
    return LSQuizIntroScreen(viewModel: vm)
        .preferredColorScheme(.dark)
}
