// Source/UI/Views/Onboarding/LoadingView.swift
import SwiftUI

struct LoadingView: View {
    @State private var vm = LoadingViewModel()
    
    // UI State
    @State private var opacity: Double = 0.0
    @State private var showLoginScreen = false
    
    var body: some View {
        ZStack {
            // Background
            Color("AppBackgroundColor")
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Image("AppLogo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 300, height: 300)
                    .opacity(opacity)
            }
        }
        .onAppear {
            // 1. Animasyonu başlat
            withAnimation(.easeIn(duration: 1.0)) {
                opacity = 1.0
            }
            // 2. Mantığı çalıştır (3 sn bekle ve karar ver)
            vm.startAppSequence()
        }
        .onChange(of: vm.route) { _, newRoute in
            // Eğer rota Login ise bayrağı kaldır
            if newRoute == .login {
                showLoginScreen = true
            }
        }
        // BURASI DEĞİŞTİ: Artık gerçek LoginView çağırılıyor
        .fullScreenCover(isPresented: $showLoginScreen) {
            LoginView()
        }
    }
}

#Preview {
    LoadingView()
}
