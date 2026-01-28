//
//  QuestionService.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/Services/QuestionService.swift
import Foundation

class QuestionService {
    static let shared = QuestionService()
    
    // Geçici Mock Data
    private var mockQuestions: [Question] = [
        Question(id: UUID(), text: "SwiftUI hangi yıl duyuruldu?", answer: "2019"),
        Question(id: UUID(), text: "MVVM açılımı nedir?", answer: "Model View ViewModel"),
        Question(id: UUID(), text: "iOS işletim sistemi hangi dili kullanır?", answer: "Swift & Objective-C")
    ]
    
    private init() {}
    
    func fetchQuestions() async throws -> [Question] {
        try await Task.sleep(nanoseconds: 500_000_000)
        return mockQuestions
    }
    
    func addQuestion(_ question: Question) async throws {
        try await Task.sleep(nanoseconds: 500_000_000)
        mockQuestions.append(question)
    }
    
    func deleteQuestion(id: UUID) async throws {
        try await Task.sleep(nanoseconds: 500_000_000)
        mockQuestions.removeAll { $0.id == id }
    }
}