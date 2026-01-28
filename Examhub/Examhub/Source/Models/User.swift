//
//  User.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/Models/User.swift
import Foundation

struct User: Identifiable, Codable {
    let id: String
    let username: String
    let email: String
    let role: String // "Öğrenci", "Öğretmen", "Admin"
    let isPremium: Bool
    let joinDate: Date
}