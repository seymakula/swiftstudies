//
//  UserService.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/Services/UserService.swift
import Foundation

class UserService {
    static let shared = UserService()
    
    // Geçici Mock Data
    private var mockUsers: [User] = [
        User(id: "1", username: "Ahmet Yılmaz", email: "ahmet@student.com", role: "Öğrenci", isPremium: true, joinDate: Date()),
        User(id: "2", username: "Ayşe Demir", email: "ayse@teacher.com", role: "Öğretmen", isPremium: false, joinDate: Date().addingTimeInterval(-864000)),
        User(id: "3", username: "Mehmet Can", email: "mehmet@student.com", role: "Öğrenci", isPremium: false, joinDate: Date().addingTimeInterval(-1200000)),
        User(id: "4", username: "Zeynep Kaya", email: "zeynep@student.com", role: "Öğrenci", isPremium: true, joinDate: Date().addingTimeInterval(-5000))
    ]
    
    private init() {}
    
    // Kullanıcıları Getir
    func fetchUsers() async throws -> [User] {
        try await Task.sleep(nanoseconds: 500_000_000) // 0.5 sn bekle
        return mockUsers
    }
    
    // Kullanıcı Sil
    func deleteUser(id: String) async throws {
        try await Task.sleep(nanoseconds: 500_000_000)
        mockUsers.removeAll { $0.id == id }
    }
}
