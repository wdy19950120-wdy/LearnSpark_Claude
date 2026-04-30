import SwiftUI

struct LSGoalCard: View {
    let goal: LSLearningGoal
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                ZStack {
                    Circle()
                        .fill(isSelected ? LSColors.accentSoft : LSColors.cardFillElevated)
                        .frame(width: 40, height: 40)
                    Image(systemName: goal.iconName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(isSelected ? LSColors.accent : LSColors.textSecondary)
                }
                Text(goal.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(isSelected ? LSColors.accent : LSColors.textPrimary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .frame(maxHeight: .infinity)
            .lsCard(isSelected: isSelected)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        HStack(spacing: 12) {
            LSGoalCard(goal: LSOnboardingMockData.learningGoals[0], isSelected: true) {}
                .frame(height: 110)
            LSGoalCard(goal: LSOnboardingMockData.learningGoals[1], isSelected: false) {}
                .frame(height: 110)
        }
        .padding()
    }
}
