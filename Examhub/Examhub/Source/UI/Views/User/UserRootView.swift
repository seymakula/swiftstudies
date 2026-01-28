// Source/UI/Views/User/UserRootView.swift
import SwiftUI

struct UserRootView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack(alignment: .bottom) {
            
            // 1. Seçili olan sayfayı göster
            Group {
                switch selectedTab {
                case 0:
                    UserHomeView()
                case 1:
                    FavoritesView()
                case 2:
                    ProfileView()
                default:
                    UserHomeView()
                }
            }
            // Alt sayfaların kendi NavigationStack'i olduğu için burada tekrar sarmaya gerek yok
            // Ancak TabBar'ın üstte kalması için ZStack kullanıyoruz.
            
            // 2. Sabit Tab Bar
            // Bu bar burada sabit duracak, sayfalar arkada değişecek.
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard, edges: .bottom) // Klavye açılınca TabBar yukarı kaymasın
    }
}

#Preview {
    UserRootView()
}
