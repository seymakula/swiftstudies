// Source/ViewModels/Admin/AdminQuestionsViewModel.swift
import Foundation
import Observation

@Observable
class AdminQuestionsViewModel {
    var questions: [Question] = []
    var searchText: String = ""
    var isLoading = false
    
    // Arama Filtresi
    var filteredQuestions: [Question] {
        if searchText.isEmpty {
            return questions
        } else {
            return questions.filter { $0.text.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    func fetchQuestions() {
        isLoading = true
        Task {
            do {
                let data = try await QuestionService.shared.fetchQuestions()
                await MainActor.run {
                    self.questions = data
                    self.isLoading = false
                }
            } catch {
                self.isLoading = false
            }
        }
    }
    
    func addQuestion(text: String, answer: String) {
        let newQuestion = Question(id: UUID(), text: text, answer: answer)
        Task {
            try? await QuestionService.shared.addQuestion(newQuestion)
            await fetchQuestions()
        }
    }
    
    func deleteQuestion(id: UUID) {
        if let index = questions.firstIndex(where: { $0.id == id }) {
            questions.remove(at: index)
        }
        Task {
            try? await QuestionService.shared.deleteQuestion(id: id)
        }
    }
}
