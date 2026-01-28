// Source/ViewModels/Onboarding/LoginViewModel.swift
import Foundation
import Observation

@Observable
class LoginViewModel {
    // UI Verileri
    var username = ""
    var password = ""
    var rememberMe = false
    
    // UI Durumları
    var isLoading = false
    var errorMessage: String?
    
    func login() {
        // Validasyon
        guard !username.isEmpty, !password.isEmpty else {
            errorMessage = "Lütfen alanları doldurun."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                // 1. Backend'e İstek At
                let success = try await AuthService.shared.login(username: username, pass: password)
                
                await MainActor.run {
                    self.isLoading = false
                    
                    if success {
                        print("✅ ViewModel: Giriş Başarılı! SessionManager tetikleniyor...")
                        
                        // 🔥 KRİTİK SATIR BURASI 🔥
                        // Bu satır olmazsa sayfa değişmez!
                        SessionManager.shared.login(username: self.username)
                        
                    } else {
                        self.errorMessage = "Giriş yapılamadı."
                    }
                }
            } catch {
                await MainActor.run {
                    self.isLoading = false
                    // Hata mesajını göster
                    if let apiError = error as? APIError, case .serverMessage(let msg) = apiError {
                        self.errorMessage = msg
                    } else {
                        self.errorMessage = "Hata: \(error.localizedDescription)"
                    }
                }
            }
        }
    }
}
