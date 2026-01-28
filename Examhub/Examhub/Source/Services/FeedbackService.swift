//
//  FeedbackService.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/Services/FeedbackService.swift
import Foundation

class FeedbackService {
    static let shared = FeedbackService()
    
    // Geçici Mock Data
    private var mockFeedbacks: [Feedback] = [
        Feedback(id: UUID(), email: "ahmet@student.com", message: "Sınav süresi çok kısaydı, yetiştiremedim.", date: Date()),
        Feedback(id: UUID(), email: "ayse@student.com", message: "Uygulama karanlık modda çöküyor.", date: Date().addingTimeInterval(-86400)),
        Feedback(id: UUID(), email: "mehmet@teacher.com", message: "Soru ekleme ekranında şıklar kayıyor.", date: Date().addingTimeInterval(-172800))
    ]
    
    private init() {}
    
    func fetchFeedbacks() async throws -> [Feedback] {
        try await Task.sleep(nanoseconds: 500_000_000) // 0.5 sn bekle
        return mockFeedbacks
    }
    
    func deleteFeedback(id: UUID) async throws {
        try await Task.sleep(nanoseconds: 500_000_000)
        mockFeedbacks.removeAll { $0.id == id }
    }
    // Source/Services/FeedbackService.swift içine EKLENECEK:

        // Geri Bildirim Gönder
        func sendFeedback(topic: String, message: String) async throws -> Bool {
            try await Task.sleep(nanoseconds: 1_000_000_000) // 1 sn bekle
            // Başarılı kabul ediyoruz
            return true
        }
}
