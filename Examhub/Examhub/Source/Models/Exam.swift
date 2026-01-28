//
//  Exam.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/Models/Exam.swift
import Foundation

struct Exam: Identifiable, Codable {
    let id: UUID
    let courseName: String
    let examType: String // "Vize" veya "Final"
    let duration: Int // Dakika cinsinden
    // İleride tarih, soru sayısı vb. eklenebilir
}