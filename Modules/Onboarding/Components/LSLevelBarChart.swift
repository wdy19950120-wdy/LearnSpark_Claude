import SwiftUI

struct LSLevelBarChart: View {
    let levels: [LSProficiencyLevel]
    let selectedID: String
    let youAreHereID: String
    var maxBarHeight: CGFloat = 130
    let onSelect: (String) -> Void

    var body: some View {
        HStack(alignment: .bottom, spacing: 16) {
            ForEach(levels) { level in
                bar(for: level)
                    .frame(maxWidth: .infinity)
            }
        }
        .frame(height: maxBarHeight + 56)
    }

    @ViewBuilder
    private func bar(for level: LSProficiencyLevel) -> some View {
        let isSelected = level.id == selectedID
        let isYouAreHere = level.id == youAreHereID
        let barHeight = max(24, maxBarHeight * level.barHeightRatio)

        VStack(spacing: 6) {
            ZStack(alignment: .bottom) {
                Rectangle().fill(.clear).frame(height: maxBarHeight)
                VStack(spacing: 5) {
                    if isYouAreHere {
                        Text("你在这")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(LSColors.textPrimary)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 4)
                            .background(
                                RoundedRectangle(cornerRadius: 7, style: .continuous)
                                    .fill(LSColors.cardFillElevated)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 7, style: .continuous)
                                            .strokeBorder(LSColors.cardStroke, lineWidth: 1)
                                    )
                            )
                    }
                    barShape(isSelected: isSelected, isYouAreHere: isYouAreHere, height: barHeight)
                }
            }
            Text(level.code)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(isSelected ? LSColors.accent : LSColors.textSecondary)
        }
        .contentShape(Rectangle())
        .onTapGesture { onSelect(level.id) }
    }

    @ViewBuilder
    private func barShape(isSelected: Bool, isYouAreHere: Bool, height: CGFloat) -> some View {
        let fill: Color = isYouAreHere ? LSColors.accent : LSColors.cardFillElevated
        let stroke: Color = isSelected ? LSColors.accent : LSColors.cardStroke
        UnevenRoundedRectangle(
            topLeadingRadius: 12,
            bottomLeadingRadius: 0,
            bottomTrailingRadius: 0,
            topTrailingRadius: 12,
            style: .continuous
        )
        .fill(fill)
        .frame(height: height)
        .overlay(
            UnevenRoundedRectangle(
                topLeadingRadius: 12,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: 12,
                style: .continuous
            )
            .strokeBorder(stroke, lineWidth: isSelected && !isYouAreHere ? 1.5 : 0)
        )
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        LSLevelBarChart(
            levels: LSOnboardingMockData.proficiencyLevels,
            selectedID: "a1",
            youAreHereID: "a1"
        ) { _ in }
        .padding()
    }
}
