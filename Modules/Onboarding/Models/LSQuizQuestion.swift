import Foundation

struct LSQuizOption: Identifiable, Hashable {
    let id: String
    let label: String
    let text: String
}

struct LSQuizQuestion: Identifiable, Hashable {
    let id: String
    let prompt: String
    let partOfSpeech: String
    let word: String
    let exampleSentence: String
    let direction: String
    let options: [LSQuizOption]
    let correctOptionID: String
}
