//
//  AdminService.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/Services/AdminService.swift
import Foundation

class AdminService {
    static let shared = AdminService()
    private init() {}
    
    // Dashboard İstatistiklerini Getir
    func getDashboardStats() async throws -> AdminStats {
        // Backend simülasyonu (1 saniye bekle)
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        // Sahte veri döndürüyoruz
        return AdminStats(questionCount: 1540, examCount: 12, userCount: 345)
    }
}
