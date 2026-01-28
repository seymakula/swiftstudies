//
//  ForgotPasswordViewModel.swift
//  Examhub
//
//  Created by ŞEYMA on 6.12.2025.
//


// Source/ViewModels/Onboarding/ForgotPasswordViewModel.swift
import Foundation
import Observation

@Observable
class ForgotPasswordViewModel {
    var email: String = ""
    var isLoading: Bool = false
    var isSuccess: Bool = false
    var errorMessage: String?
    
    func sendResetLink() {
        guard email.contains("@") else {
            errorMessage = "Geçerli bir e-posta adresi giriniz."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let success = try await AuthService.shared.resetPassword(email: email)
                await MainActor.run {
                    self.isLoading = false
                    if success {
                        self.isSuccess = true
                        self.errorMessage = nil
                    }
                }
            } catch {
                await MainActor.run {
                    self.isLoading = false
                    self.errorMessage = "Bir hata oluştu. Lütfen tekrar deneyin."
                }
            }
        }
    }
}
