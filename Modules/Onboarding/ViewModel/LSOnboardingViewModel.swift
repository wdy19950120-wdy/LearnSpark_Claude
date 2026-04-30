import SwiftUI

enum LSOnboardingStep: Int, CaseIterable {
    case languageSelection
    case goalSelection
    case quizIntro
    case quiz
    case currentLevel

    var topProgressIndex: Int? {
        switch self {
        case .languageSelection: return nil
        case .goalSelection: return 0
        case .quizIntro, .quiz: return 1
        case .currentLevel: return 2
        }
    }
}

enum LSAnswerState: Equatable {
    case idle
    case selected
    case correct
    case wrong
}

@MainActor
final class LSOnboardingViewModel: ObservableObject {

    @Published var step: LSOnboardingStep = .languageSelection

    @Published var selectedLearnLanguageID: String?
    @Published var selectedNativeLanguageID: String? = "zh"
    @Published var pickedExtraNativeLanguage: LSLanguage?

    @Published var selectedGoalIDs: Set<String> = []

    @Published var currentQuestionIndex: Int = 0
    @Published var selectedOptionID: String?
    @Published var hasChecked: Bool = false
    @Published var quizCompleted: Bool = false

    @Published var selectedLevelID: String = "a1"

    let learnLanguages = LSOnboardingMockData.primaryLearnLanguages
    let primaryNativeLanguages = LSOnboardingMockData.primaryNativeLanguages
    let extraNativeLanguages = LSOnboardingMockData.extraNativeLanguages
    let goals = LSOnboardingMockData.learningGoals
    let questions = LSOnboardingMockData.quizQuestions
    let levels = LSOnboardingMockData.proficiencyLevels

    let resultLevelID: String = "a1"

    var canContinueLanguage: Bool {
        selectedLearnLanguageID != nil &&
        (selectedNativeLanguageID != nil || pickedExtraNativeLanguage != nil)
    }

    var canContinueGoal: Bool { !selectedGoalIDs.isEmpty }

    var currentQuestion: LSQuizQuestion { questions[currentQuestionIndex] }

    var canCheckAnswer: Bool { selectedOptionID != nil && !hasChecked }

    var isLastQuestion: Bool { currentQuestionIndex >= questions.count - 1 }

    var isAnswerCorrect: Bool {
        guard let id = selectedOptionID else { return false }
        return id == currentQuestion.correctOptionID
    }

    func answerState(for option: LSQuizOption) -> LSAnswerState {
        guard let selected = selectedOptionID else { return .idle }
        if hasChecked {
            if option.id == currentQuestion.correctOptionID, option.id == selected { return .correct }
            if option.id == selected { return .wrong }
            if option.id == currentQuestion.correctOptionID { return .idle }
            return .idle
        } else {
            return option.id == selected ? .selected : .idle
        }
    }

    func toggleLearnLanguage(_ id: String) {
        selectedLearnLanguageID = (selectedLearnLanguageID == id) ? nil : id
    }

    func selectPrimaryNative(_ id: String) {
        selectedNativeLanguageID = id
        pickedExtraNativeLanguage = nil
    }

    func pickExtraNative(_ language: LSLanguage) {
        pickedExtraNativeLanguage = language
        selectedNativeLanguageID = nil
    }

    func toggleGoal(_ id: String) {
        if selectedGoalIDs.contains(id) {
            selectedGoalIDs.remove(id)
        } else {
            selectedGoalIDs.insert(id)
        }
    }

    func selectOption(_ id: String) {
        guard !hasChecked else { return }
        selectedOptionID = id
    }

    func checkAnswer() {
        guard selectedOptionID != nil else { return }
        hasChecked = true
    }

    func goToNextQuestion() {
        if isLastQuestion {
            quizCompleted = true
            return
        }
        currentQuestionIndex += 1
        selectedOptionID = nil
        hasChecked = false
    }

    func resetQuiz() {
        currentQuestionIndex = 0
        selectedOptionID = nil
        hasChecked = false
        quizCompleted = false
    }

    func advance(to step: LSOnboardingStep) {
        self.step = step
    }

    func continueFromLanguage() {
        guard canContinueLanguage else { return }
        step = .goalSelection
    }

    func continueFromGoal() {
        guard canContinueGoal else { return }
        step = .quizIntro
    }

    func startQuiz() {
        resetQuiz()
        step = .quiz
    }

    func continueFromQuiz() {
        guard quizCompleted else { return }
        selectedLevelID = resultLevelID
        step = .currentLevel
    }

    func goBack() {
        switch step {
        case .languageSelection: break
        case .goalSelection: step = .languageSelection
        case .quizIntro: step = .goalSelection
        case .quiz: step = .quizIntro
        case .currentLevel:
            resetQuiz()
            step = .quiz
        }
    }
}
