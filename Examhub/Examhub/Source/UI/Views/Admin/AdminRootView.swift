//
//  AdminRootView.swift
//  Examhub
//
//  Created by ŞEYMA on 22.11.2025.
//


import SwiftUI

struct AdminRootView: View {
    var body: some View {
        // Admin paneli için alt menü (Tab Bar) yapısı
        TabView {
            
            // 1. Sekme: Yönetici Ana Paneli (İstatistikler vb.)
            NavigationStack {
                AdminHomeView()
            }
            .tabItem {
                Label("Panel", systemImage: "chart.pie.fill")
            }
            
            // 2. Sekme: Sınav Yönetimi
            NavigationStack {
                ExamsView()
            }
            .tabItem {
                Label("Sınavlar", systemImage: "doc.text.fill")
            }
            
            // 3. Sekme: Kullanıcı Yönetimi
            NavigationStack {
                UsersView()
            }
            .tabItem {
                Label("Kullanıcılar", systemImage: "person.3.fill")
            }
            
            // 4. Sekme: Geri Bildirimler
            NavigationStack {
                AdminFeedbackView()
            }
            .tabItem {
                Label("Geri Bildirim", systemImage: "envelope.fill")
            }
        }
    }
}

// ÖNİZLEME (Preview)
#Preview {
    AdminRootView()
}