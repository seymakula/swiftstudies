// Source/ViewModels/User/EditProfileViewModel.swift
import Foundation
import Observation

@Observable
class EditProfileViewModel {
    var username: String = ""
    
    // ✅ YENİ: Mevcut Şifre alanı geri geldi
    var currentPassword: String = ""
    var newPassword: String = ""
    
    var isLoading = false
    var isSaved = false
    var errorMessage: String?
    
    init() {
        self.username = SessionManager.shared.currentUserName ?? "Kullanıcı"
    }
    
    func saveProfile(imageData: Data?) {
        // 1. Kullanıcı adı boş olamaz
        guard !username.isEmpty else {
            errorMessage = "Kullanıcı adı boş olamaz."
            return
        }
        
        // 2. Eğer yeni şifre girildiyse, mevcut şifre ZORUNLUDUR
        if !newPassword.isEmpty && currentPassword.isEmpty {
            errorMessage = "Şifrenizi değiştirmek için lütfen mevcut şifrenizi girin."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                // Şifre alanları boşsa nil gönderelim
                let currentPassToSend = currentPassword.isEmpty ? nil : currentPassword
                let newPassToSend = newPassword.isEmpty ? nil : newPassword
                
                // Servise gönderiyoruz
                _ = try await AuthService.shared.updateProfile(
                    username: username,
                    currentPassword: currentPassToSend,
                    newPassword: newPassToSend
                )
                
                await MainActor.run {
                    self.isLoading = false
                    self.isSaved = true
                    
                    // SessionManager Güncelle
                    SessionManager.shared.currentUserName = self.username
                    if let data = imageData {
                        SessionManager.shared.currentUserImageData = data
                    }
                    
                    // İşlem başarılı olunca şifre alanlarını temizle
                    self.currentPassword = ""
                    self.newPassword = ""
                }
            } catch {
                await MainActor.run {
                    self.isLoading = false
                    // Servisten gelen hatayı göster (Örn: Mevcut şifre yanlış)
                    if let apiError = error as? APIError, case .serverMessage(let msg) = apiError {
                        self.errorMessage = msg
                    } else {
                        self.errorMessage = "Güncelleme başarısız."
                    }
                }
            }
        }
    }
}
