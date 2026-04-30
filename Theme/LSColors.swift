import SwiftUI

enum LSColors {
    static let background = Color(red: 0.04, green: 0.05, blue: 0.07)
    static let cardFill = Color(red: 0.10, green: 0.11, blue: 0.14)
    static let cardFillElevated = Color(red: 0.13, green: 0.14, blue: 0.17)
    static let cardStroke = Color.white.opacity(0.06)

    static let accent = Color(red: 0.31, green: 0.85, blue: 0.89)
    static let accentMuted = Color(red: 0.20, green: 0.55, blue: 0.62)
    static let accentSoft = Color(red: 0.31, green: 0.85, blue: 0.89).opacity(0.18)

    static let textPrimary = Color.white
    static let textSecondary = Color.white.opacity(0.65)
    static let textTertiary = Color.white.opacity(0.45)
    static let textDisabled = Color.white.opacity(0.35)

    static let danger = Color(red: 0.94, green: 0.30, blue: 0.36)
    static let success = Color(red: 0.30, green: 0.82, blue: 0.55)
}
