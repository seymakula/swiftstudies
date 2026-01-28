

// Source/ViewModels/Admin/AdminFeedbackViewModel.swift
import Foundation
import Observation

@Observable
class AdminFeedbackViewModel {
    var feedbacks: [Feedback] = []
    var isLoading = false
    
    // Verileri Çek
    func fetchFeedbacks() {
        isLoading = true
        Task {
            do {
                let data = try await FeedbackService.shared.fetchFeedbacks()
                await MainActor.run {
                    self.feedbacks = data
                    self.isLoading = false
                }
            } catch {
                print("Hata: \(error)")
                self.isLoading = false
            }
        }
    }
    
    // Silme İşlemi
    func deleteFeedback(id: UUID) {
        // UI'dan hemen sil (Optimistic UI)
        if let index = feedbacks.firstIndex(where: { $0.id == id }) {
            feedbacks.remove(at: index)
        }
        
        Task {
            try? await FeedbackService.shared.deleteFeedback(id: id)
        }
    }
}
