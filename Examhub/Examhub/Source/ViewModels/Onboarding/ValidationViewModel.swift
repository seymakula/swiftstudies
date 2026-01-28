

// Source/ViewModels/Onboarding/ValidationViewModel.swift
import Foundation
import Observation

@Observable
class ValidationViewModel {
    // UI Verileri
    var code: [String] = Array(repeating: "", count: 4)
    var email: String = "" // Önceki sayfadan gelecek
    
    // UI Durumları
    var isLoading = false
    var errorMessage: String?
    var isVerified = false
    
    // Tüm kutular dolu mu?
    var isCodeComplete: Bool {
        return !code.contains("")
    }
    
    // Kodları birleştirip string yap (Örn: ["1", "2", "3", "4"] -> "1234")
    var codeString: String {
        return code.joined()
    }
    
    func submitCode() {
        guard isCodeComplete else { return }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let success = try await AuthService.shared.verifyOTP(email: email, code: codeString)
                
                await MainActor.run {
                    self.isLoading = false
                    if success {
                        self.isVerified = true
                    }
                }
            } catch {
                await MainActor.run {
                    self.isLoading = false
                    self.errorMessage = "Girdiğiniz kod hatalı. Lütfen tekrar deneyin."
                    // Hata olunca kutuları temizlemek istersen:
                    // self.code = Array(repeating: "", count: 4)
                }
            }
        }
    }
}
