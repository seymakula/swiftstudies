//// Source/ViewModels/Onboarding/LoadingViewModel.swift
import Foundation
import Observation // iOS 17+ Modern State Management

// Uygulamanın gidebileceği rotaları tanımlıyoruz
enum AppRoute {
    case none
    case onboarding
    case login
    case mainApp // Kullanıcı zaten giriş yapmışsa
}

@Observable
class LoadingViewModel {
    var route: AppRoute = .none
    
    // Uygulama açılınca çalışacak ana fonksiyon
    func startAppSequence() {
        Task {
            // 1. Simüle edilmiş bekleme süresi (Animasyonun bitmesi veya API kontrolü için)
            // 3 saniye = 3 * 1 milyar nanosaniye
            try? await Task.sleep(nanoseconds: 3_000_000_000)
            
            // 2. İleride buraya "AuthService.shared.isUserLoggedIn()" kontrolü ekleyeceğiz.
            // Şimdilik varsayılan olarak Login ekranına yönlendiriyoruz.
            await checkUserStatus()
        }
    }
    
    // Kullanıcı durumunu kontrol eden fonksiyon
    private func checkUserStatus() async {
        // Örnek Senaryo:
        // let isLoggedIn = AuthService.shared.hasToken()
        let isLoggedIn = false // Şimdilik manuel false yapıyoruz
        
        if isLoggedIn {
            self.route = .mainApp
        } else {
            // İlk kez açıyorsa Onboarding, değilse Login de olabilir
            self.route = .login
        }
    }
}
//  LoadingVİewModel.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//

