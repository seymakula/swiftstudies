//
//  AdminExamsViewModel.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/ViewModels/Admin/AdminExamsViewModel.swift
import Foundation
import Observation

@Observable
class AdminExamsViewModel {
    var exams: [Exam] = []
    var searchText: String = ""
    var isLoading = false
    
    // Arama filtresi mantığı
    var filteredExams: [Exam] {
        if searchText.isEmpty {
            return exams
        } else {
            return exams.filter { $0.courseName.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    // Listeyi Çek
    func fetchExams() {
        isLoading = true
        Task {
            do {
                self.exams = try await ExamService.shared.fetchExams()
                self.isLoading = false
            } catch {
                print("Hata: \(error)")
                self.isLoading = false
            }
        }
    }
    
    // Sınav Ekle
    func addExam(course: String, type: String, duration: Int) {
        let newExam = Exam(id: UUID(), courseName: course, examType: type, duration: duration)
        
        Task {
            try? await ExamService.shared.addExam(newExam)
            await fetchExams() // Listeyi yenile
        }
    }
    
    // Sınav Sil
    func deleteExam(id: UUID) {
        Task {
            try? await ExamService.shared.deleteExam(id: id)
            await fetchExams() // Listeyi yenile
        }
    }
}
