// Source/ViewModels/Admin/FeedbackDetailViewModel.swift
import Foundation
import Observation

@Observable
class FeedbackDetailViewModel {
    var feedback: Feedback
    
    // İleride "Yanıtla" özelliği eklersek burası kullanılacak
    var replyText: String = ""
    var isSendingReply: Bool = false
    
    // View başlatılırken veriyi alıyoruz
    init(feedback: Feedback) {
        self.feedback = feedback
    }
    
    // Tarihi View için formatlayan computed property (Logic View'dan çıkarıldı)
    var formattedDate: String {
        return feedback.date.formatted(date: .long, time: .shortened)
    }
    
    // Örnek Aksiyon: Okundu olarak işaretle (Simülasyon)
    func markAsRead() {
        print("Geri bildirim okundu işaretlendi: \(feedback.id)")
        // Burada Service çağrısı yapılabilir
    }
}

