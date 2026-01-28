//
//  Question.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/Models/Question.swift
import Foundation

struct Question: Identifiable, Codable {
    let id: UUID
    let text: String
    let answer: String // Doğru Cevap
    // İstersen buraya 'options: [String]' ekleyerek şıkları da tutabilirsin
}