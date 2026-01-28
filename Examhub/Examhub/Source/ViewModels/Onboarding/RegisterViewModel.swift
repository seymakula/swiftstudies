// Source/ViewModels/Onboarding/RegisterViewModel.swift
import Foundation
import Observation

@Observable
class RegisterViewModel {
    // UI Verileri
    var fullName = ""
    var email = ""
    var password = ""
    
    // UI Durumları
    var isLoading = false
    var errorMessage: String?
    var isRegistered = false // Kayıt başarılı mı?
    
    func register() {
        // 1. Basit Validasyonlar
        guard !fullName.isEmpty else {
            errorMessage = "Lütfen adınızı giriniz."
            return
        }
        guard email.contains("@") else {
            errorMessage = "Geçerli bir e-posta giriniz."
            return
        }
        guard password.count >= 6 else {
            errorMessage = "Şifre en az 6 karakter olmalıdır."
            return
        }
        
        // 2. İşlemi Başlat
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                // 3. Servis Çağrısı
                print("🚀 ViewModel: Kayıt işlemi başlatılıyor...")
                let success = try await AuthService.shared.register(fullName: fullName, email: email, pass: password)
                
                await MainActor.run {
                    self.isLoading = false
                    if success {
                        print("✅ ViewModel: Kayıt Başarılı!")
                        self.isRegistered = true
                    }
                }
            } catch {
                await MainActor.run {
                    self.isLoading = false
                    
                    // 🔥 KRİTİK DÜZELTME: Hatayı gizlemek yerine detayını gösteriyoruz
                    print("❌ ViewModel Hatası: \(error)")
                    
                    // Eğer hata APIError tipindeyse mesajını al, değilse genel mesaj göster
                    if let apiError = error as? APIError {
                        switch apiError {
                        case .serverMessage(let msg):
                            self.errorMessage = msg // Backend'den gelen "Email zaten kayıtlı" mesajı
                        case .invalidURL:
                            self.errorMessage = "Bağlantı adresi hatalı."
                        case .requestFailed:
                            self.errorMessage = "Sunucuya ulaşılamıyor (Request Failed)."
                        case .decodingError:
                            self.errorMessage = "Veri okuma hatası."
                        }
                    } else {
                        // İnternet yoksa veya başka bir sistemsel hata varsa
                        self.errorMessage = "Hata: \(error.localizedDescription)"
                    }
                }
            }
        }
    }
}
