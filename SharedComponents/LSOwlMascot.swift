import SwiftUI

struct LSOwlMascot: View {
    var size: CGFloat = 140

    var body: some View {
        ZStack {
            Circle()
                .fill(LSColors.accent.opacity(0.18))
                .frame(width: size * 1.55, height: size * 1.55)
                .blur(radius: 36)
            Text("🦉")
                .font(.system(size: size))
        }
        .frame(width: size * 1.6, height: size * 1.6)
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        LSOwlMascot()
    }
}
