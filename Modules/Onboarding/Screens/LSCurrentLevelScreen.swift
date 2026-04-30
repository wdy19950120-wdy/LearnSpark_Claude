import SwiftUI

struct LSCurrentLevelScreen: View {
    @ObservedObject var viewModel: LSOnboardingViewModel

    private var selectedLevel: LSProficiencyLevel {
        viewModel.levels.first { $0.id == viewModel.selectedLevelID } ?? viewModel.levels[0]
    }

    private var resultLevel: LSProficiencyLevel {
        viewModel.levels.first { $0.id == viewModel.resultLevelID } ?? viewModel.levels[0]
    }

    var body: some View {
        ZStack {
            LSColors.background.ignoresSafeArea()
            GeometryReader { geo in
                let isCompact = geo.size.height < 720
                let chartHeight: CGFloat = isCompact ? 100 : 130
                VStack(alignment: .leading, spacing: 0) {
                    topBar
                    Spacer(minLength: 12)
                    headerBlock
                    Spacer(minLength: 10)
                    levelBadge
                    Spacer(minLength: 8)
                    LSLevelBarChart(
                        levels: viewModel.levels,
                        selectedID: viewModel.selectedLevelID,
                        youAreHereID: viewModel.resultLevelID,
                        maxBarHeight: chartHeight
                    ) { id in
                        viewModel.selectedLevelID = id
                    }
                    Spacer(minLength: 12)
                    detailCard(compact: isCompact)
                    Spacer(minLength: 12)
                    LSPrimaryButton(title: "制定我的学习计划", trailingChevron: false) {
                        // 后续步骤暂未实现
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 6)
                .padding(.bottom, 8)
                .frame(width: geo.size.width, height: geo.size.height)
            }
        }
    }

    private var topBar: some View {
        HStack(spacing: 12) {
            LSBackButton { viewModel.goBack() }
            LSSegmentedProgressBar(totalSegments: 5, activeIndex: 2)
                .padding(.trailing, 16)
        }
    }

    private var headerBlock: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("你的英语等级")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(LSColors.textPrimary)
            Text("点击柱子查看每个等级的要求")
                .font(.system(size: 13))
                .foregroundStyle(LSColors.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var levelBadge: some View {
        HStack {
            Text(resultLevel.code)
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(LSColors.textPrimary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(LSColors.cardFillElevated)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .strokeBorder(LSColors.cardStroke, lineWidth: 1)
                        )
                )
                .lsGlow(color: LSColors.accent, radius: 12, enabled: true)
            Spacer()
        }
    }

    private func detailCard(compact: Bool) -> some View {
        VStack(alignment: .leading, spacing: compact ? 10 : 12) {
            HStack(spacing: 12) {
                ZStack {
                    Circle().fill(LSColors.cardFillElevated)
                        .frame(width: 44, height: 44)
                        .overlay(Circle().strokeBorder(LSColors.cardStroke, lineWidth: 1))
                    Text(selectedLevel.code)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(LSColors.textPrimary)
                }
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 8) {
                        Text(selectedLevel.chineseName)
                            .font(.system(size: 17, weight: .bold))
                            .foregroundStyle(LSColors.textPrimary)
                        if selectedLevel.id == viewModel.resultLevelID {
                            Text("当前等级")
                                .font(.system(size: 10, weight: .medium))
                                .foregroundStyle(LSColors.textSecondary)
                                .padding(.horizontal, 7)
                                .padding(.vertical, 2)
                                .background(
                                    Capsule().fill(LSColors.cardFillElevated)
                                        .overlay(Capsule().strokeBorder(LSColors.cardStroke, lineWidth: 1))
                                )
                        }
                    }
                    Text(selectedLevel.englishName)
                        .font(.system(size: 12))
                        .foregroundStyle(LSColors.textTertiary)
                }
                Spacer()
            }

            Text(selectedLevel.summary)
                .font(.system(size: 13))
                .foregroundStyle(LSColors.textSecondary)
                .lineLimit(compact ? 2 : 3)
                .fixedSize(horizontal: false, vertical: true)

            LazyVGrid(
                columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)],
                spacing: 8
            ) {
                ForEach(selectedLevel.skills) { skill in
                    skillCell(skill, compact: compact)
                }
            }
        }
        .padding(compact ? 14 : 16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(LSColors.cardFill)
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .strokeBorder(LSColors.cardStroke, lineWidth: 1)
                )
        )
    }

    private func skillCell(_ skill: LSSkillDescription, compact: Bool) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 5) {
                Text(skill.icon).font(.system(size: 14))
                Text(skill.title)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(LSColors.textPrimary)
            }
            Text(skill.detail)
                .font(.system(size: 11))
                .foregroundStyle(LSColors.textSecondary)
                .lineLimit(compact ? 2 : 3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(LSColors.cardFillElevated)
        )
    }
}

#Preview {
    let vm = LSOnboardingViewModel()
    vm.step = .currentLevel
    return LSCurrentLevelScreen(viewModel: vm).preferredColorScheme(.dark)
}
