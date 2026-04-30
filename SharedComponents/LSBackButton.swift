import SwiftUI

struct LSBackButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "chevron.left")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(LSColors.textPrimary)
                .frame(width: 36, height: 36, alignment: .leading)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ZStack {
        LSColors.background.ignoresSafeArea()
        LSBackButton {}
    }
}
