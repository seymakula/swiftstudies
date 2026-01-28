// Source/ViewModels/User/DersSayfasiViewModel.swift
import Foundation
import Observation

@Observable
class DersSayfasiViewModel {
    var courseName: String
    var exams: [Exam] = []
    var isLoading = false
    
    init(courseName: String) {
        self.courseName = courseName
    }
    
    func fetchExams() {
        isLoading = true
        Task {
            let data = await UserExamService.shared.getExamsForCourse(courseName: courseName)
            await MainActor.run {
                self.exams = data
                self.isLoading = false
            }
        }
    }
}
