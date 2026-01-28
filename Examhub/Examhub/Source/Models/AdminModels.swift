// Dosya Yolu: Source/Models/AdminModels.swift
import Foundation

// MARK: - Admin Modelleri

struct FeedbackItem: Identifiable {
    let id = UUID()
    let email: String
    let date: Date
    var isRead: Bool
}

struct ExamItem: Identifiable {
    let id = UUID()
    let courseName: String
    let examType: String // Vize, Final vb.
}//
//  AdminModels.swift
//  Examhub
//
//  Created by ŞEYMA on 22.11.2025.
//

