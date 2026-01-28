// ContentView.swift

import SwiftUI

struct ContentView: View {
    @State private var session = SessionManager.shared
    
    var body: some View {
        Group {
            if session.isLoggedIn {
                // --- KONTROL MEKANİZMASI ---
                // Admin ise Admin Paneli
                if session.currentUserName?.lowercased() == "admin" {
                    AdminHomeView()
                } else {
                    // Öğrenci ise ARTIK ROOT SAYFAYA GİDİYORUZ 🚀
                    UserRootView()
                }
                
            } else {
                // Giriş yapılmadıysa
                LoadingView()
            }
        }
        .animation(.easeInOut, value: session.isLoggedIn)
    }
}
