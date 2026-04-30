import SwiftUI

struct LSLanguageSelectionScreen: View {
    @ObservedObject var viewModel: LSOnboardingViewModel
    @State private var showingMoreLanguages = false

    private let learnColumns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 3)
    private let nativeColumns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 4)

    var body: some View {
        ZStack {
            LSColors.background.ignoresSafeArea()
            GeometryReader { geo in
                let isCompact = geo.size.height < 720
                VStack(spacing: 0) {
                    headerSection(compact: isCompact)
                    Spacer(minLength: 12)
                    learnSection
                    Spacer(minLength: 8)
                    nativeSection
                    Spacer(minLength: 8)
                    LSMoreLanguagesRow(pickedLanguage: viewModel.pickedExtraNativeLanguage) {
                        showingMoreLanguages = true
                    }
                    Spacer(minLength: 12)
                    LSPrimaryButton(
                        title: "继续",
                        isEnabled: viewModel.canContinueLanguage
                    ) {
                        viewModel.continueFromLanguage()
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 6)
                .padding(.bottom, 8)
                .frame(width: geo.size.width, height: geo.size.height)
            }
        }
        .sheet(isPresented: $showingMoreLanguages) {
            LSMoreLanguagesSheet(
                languages: viewModel.extraNativeLanguages,
                selectedLanguage: viewModel.pickedExtraNativeLanguage
            ) { language in
                viewModel.pickExtraNative(language)
                showingMoreLanguages = false
            }
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
        }
    }

    private func headerSection(compact: Bool) -> some View {
        VStack(spacing: compact ? 6 : 10) {
            LSOwlMascot(size: compact ? 76 : 96)
            HStack(spacing: 6) {
                Text("欢迎！让我了解你")
                    .font(.system(size: compact ? 22 : 24, weight: .bold))
                    .foregroundStyle(LSColors.textPrimary)
                Text("👋").font(.system(size: compact ? 20 : 22))
            }
            Text("让我为你定制专属学习体验")
                .font(.system(size: 13))
                .foregroundStyle(LSColors.textSecondary)
        }
    }

    private var learnSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("我想学习")
                .font(.system(size: 13))
                .foregroundStyle(LSColors.textSecondary)
            LazyVGrid(columns: learnColumns, spacing: 10) {
                ForEach(viewModel.learnLanguages) { language in
                    LSLanguageCard(
                        language: language,
                        isSelected: viewModel.selectedLearnLanguageID == language.id
                    ) {
                        viewModel.toggleLearnLanguage(language.id)
                    }
                }
            }
        }
    }

    private var nativeSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("我的母语")
                .font(.system(size: 13))
                .foregroundStyle(LSColors.textSecondary)
            LazyVGrid(columns: nativeColumns, spacing: 10) {
                ForEach(viewModel.primaryNativeLanguages) { language in
                    LSLanguageCard(
                        language: language,
                        isSelected: viewModel.selectedNativeLanguageID == language.id,
                        compact: true
                    ) {
                        viewModel.selectPrimaryNative(language.id)
                    }
                }
            }
        }
    }
}

#Preview {
    LSLanguageSelectionScreen(viewModel: LSOnboardingViewModel())
        .preferredColorScheme(.dark)
}
