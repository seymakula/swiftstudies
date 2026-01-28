// Source/ViewModels/User/ProfileViewModel.swift
import Foundation
import Observation

@Observable
class ProfileViewModel {
    var user: User? // Kullanıcı bilgisi
    var isLoading = false
    
    // Navigasyon Durumları
    var showFeedback = false
    var showEditProfile = false
    
    init() {
        fetchUserProfile()
    }
    
    // ✅ DÜZELTİLEN KISIM: Backend'den Gerçek Veri Çekme
    func fetchUserProfile() {
        isLoading = true
        
        Task {
            do {
                // 1. AuthService üzerinden backend'e istek atıyoruz
                // (GET /api/users/profile)
                let userProfile = try await AuthService.shared.getUserProfile()
                
                await MainActor.run {
                    // 2. Gelen gerçek veriyi ekrana basıyoruz
                    self.user = userProfile
                    self.isLoading = false
                    
                    // 3. Uygulamanın genel hafızasını (SessionManager) da güncelliyoruz
                    // Böylece 'Ana Sayfa'daki 'Hoşgeldin X' yazısı da güncellenir.
                    SessionManager.shared.currentUserName = userProfile.username
                }
            } catch {
                print("Profil yüklenirken hata oluştu: \(error)")
                
                await MainActor.run {
                    self.isLoading = false
                    // Eğer hata olursa (internet yoksa vs.) SessionManager'daki ismi kullanarak geçici bir profil oluşturuyoruz
                    if self.user == nil {
                        let currentName = SessionManager.shared.currentUserName ?? "Kullanıcı"
                        self.user = User(
                            id: "0",
                            username: currentName,
                            email: "Bilgi yüklenemedi",
                            role: "Öğrenci",
                            isPremium: false,
                            joinDate: Date()
                        )
                    }
                }
            }
        }
    }
    
    // Çıkış Yap
    func logout() {
        // 1. Servis tarafında çıkış
        AuthService.shared.logout()
        // 2. Global yöneticiye bildir -> ContentView Login ekranına döner
        SessionManager.shared.logout()
    }
    
    // Hesap Sil
    func deleteAccount() {
        isLoading = true
        Task {
            try? await AuthService.shared.deleteAccount()
            await MainActor.run {
                self.isLoading = false
                self.logout() // Silindikten sonra çıkış yap
            }
        }
    }
}
