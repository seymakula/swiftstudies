// Source/ViewModels/User/UserExamDetailViewModel.swift
import Foundation
import Observation

@Observable
class UserExamDetailViewModel {
    var examTitle: String
    var examType: String = "Vize"
    var duration: Int = 60
    var questionCount: Int = 20
    var description: String = "Bu sınav teori merkezlidir. Başarı notuna etkisi %40'tır. Lütfen internet bağlantınızı kontrol ediniz."
    
    var isExamStarted = false // Sınav ekranına geçiş için
    
    init(examTitle: String) {
        self.examTitle = examTitle
        // İleride burada Service.getExamDetails(id: ...) çağrılır
    }
    
    func startExam() {
        // Sınav başlatma mantığı (API çağrısı vs.)
        isExamStarted = true
    }
}
//

