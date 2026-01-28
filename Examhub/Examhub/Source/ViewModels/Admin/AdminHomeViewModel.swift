// Source/ViewModels/Admin/AdminHomeViewModel.swift
import Foundation
import Observation

@Observable
class AdminHomeViewModel {
    // UI Verileri (Varsayılan 0 başlıyor)
    var stats = AdminStats(questionCount: 0, examCount: 0, userCount: 0)
    var isLoading = false
    var errorMessage: String?
    
    func fetchDashboardStats() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let fetchedStats = try await AdminService.shared.getDashboardStats()
            
            await MainActor.run {
                self.stats = fetchedStats
                self.isLoading = false
            }
        } catch {
            await MainActor.run {
                self.errorMessage = "İstatistikler yüklenemedi."
                self.isLoading = false
            }
        }
    }
}
