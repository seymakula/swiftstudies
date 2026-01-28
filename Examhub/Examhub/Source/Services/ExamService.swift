
// Source/Services/ExamService.swift
import Foundation

class ExamService {
    static let shared = ExamService()
    
    // Mock Data (Admin Panelindeki Sınavlar)
    private var mockExams: [Exam] = [
        Exam(id: UUID(), courseName: "Matematik 101", examType: "Vize", duration: 60),
        Exam(id: UUID(), courseName: "Fizik 202", examType: "Final", duration: 90),
        Exam(id: UUID(), courseName: "Tarih", examType: "Vize", duration: 45)
    ]
    
    private init() {}
    
    // Sınavları Getir
    func fetchExams() async throws -> [Exam] {
        try await Task.sleep(nanoseconds: 500_000_000)
        return mockExams
    }
    
    // Sınav Ekle
    func addExam(_ exam: Exam) async throws {
        try await Task.sleep(nanoseconds: 500_000_000)
        mockExams.append(exam)
    }
    
    // Sınav Sil
    func deleteExam(id: UUID) async throws {
        try await Task.sleep(nanoseconds: 500_000_000)
        mockExams.removeAll { $0.id == id }
    }
}
