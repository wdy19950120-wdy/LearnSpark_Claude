import SwiftUI

struct LSQuizProgressHeader: View {
    let currentIndex: Int
    let total: Int

    private var progress: CGFloat {
        guard total > 0 else { return 0 }
        return CGFloat(currentIndex + 1) / CGFloat(total)
    }

    var body: some View {
        HStack(spacing: 14) {
            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(LSColors.cardFillElevated)
                    Capsule()
                        .fill(LSColors.accent)
                        .frame(width: max(8, proxy.size.width * progress))
                        .lsGlow(color: LSColors.accent, radius: 6, enabled: true)
                }
            }
            .frame(height: 8)

            HStack(spacing: 4) {
                Image(systemName: "bolt.fill")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(LSColors.accent)
                Text("\(currentIndex + 1) / \(total)")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(LSColors.textPrimary)
            }
        }
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        VStack(spacing: 24) {
            LSQuizProgressHeader(currentIndex: 0, total: 5)
            LSQuizProgressHeader(currentIndex: 2, total: 5)
            LSQuizProgressHeader(currentIndex: 4, total: 5)
        }
        .padding()
    }
}
