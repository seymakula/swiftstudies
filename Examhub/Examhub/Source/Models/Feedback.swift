//
//  Feedback.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/Models/Feedback.swift
import Foundation

struct Feedback: Identifiable, Codable {
    let id: UUID
    let email: String
    let message: String
    let date: Date
}