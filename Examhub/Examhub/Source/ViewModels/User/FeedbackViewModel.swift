// Source/ViewModels/User/FeedbackViewModel.swift
import Foundation
import Observation

@Observable
class FeedbackViewModel {
    var selectedTopic = ""
    var feedbackText = ""
    
    var isLoading = false
    var isSent = false
    var errorMessage: String?
    
    let topics = ["Uygulama Hatası", "Öneri", "Performans", "Diğer"]
    
    func sendFeedback() {
        guard !selectedTopic.isEmpty else {
            errorMessage = "Lütfen bir konu seçin."
            return
        }
        guard !feedbackText.isEmpty else {
            errorMessage = "Lütfen mesajınızı yazın."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                // Servis çağrısı
                let success = try await FeedbackService.shared.sendFeedback(topic: selectedTopic, message: feedbackText)
                
                await MainActor.run {
                    self.isLoading = false
                    if success {
                        self.isSent = true
                        // Formu temizle
                        self.selectedTopic = ""
                        self.feedbackText = ""
                    }
                }
            } catch {
                await MainActor.run {
                    self.isLoading = false
                    self.errorMessage = "Gönderilemedi. Lütfen tekrar deneyin."
                }
            }
        }
    }
}

