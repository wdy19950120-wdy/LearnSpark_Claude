import Foundation

struct LSSkillDescription: Identifiable, Hashable {
    let id: String
    let icon: String
    let title: String
    let detail: String
}

struct LSProficiencyLevel: Identifiable, Hashable {
    let id: String
    let code: String
    let chineseName: String
    let englishName: String
    let summary: String
    let skills: [LSSkillDescription]
    let barHeightRatio: CGFloat
}
