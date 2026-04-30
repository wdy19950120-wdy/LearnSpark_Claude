import SwiftUI

struct LSSegmentedProgressBar: View {
    let totalSegments: Int
    let activeIndex: Int?
    var spacing: CGFloat = 8
    var height: CGFloat = 4

    var body: some View {
        HStack(spacing: spacing) {
            ForEach(0..<totalSegments, id: \.self) { index in
                Capsule()
                    .fill(isActive(index) ? LSColors.accent : LSColors.cardFillElevated)
                    .frame(height: height)
            }
        }
        .frame(maxWidth: .infinity)
    }

    private func isActive(_ index: Int) -> Bool {
        guard let activeIndex else { return false }
        return index <= activeIndex
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        VStack(spacing: 20) {
            LSSegmentedProgressBar(totalSegments: 5, activeIndex: 0)
            LSSegmentedProgressBar(totalSegments: 5, activeIndex: 1)
            LSSegmentedProgressBar(totalSegments: 5, activeIndex: 2)
        }
        .padding()
    }
}
