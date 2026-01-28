import SwiftUI

struct CustomTabBar: View {
    @Binding var selectedTab: Int

    var body: some View {
        HStack {
            TabBarButton(icon: "house.fill", title: "Ana Sayfa", tab: 0, selectedTab: $selectedTab)
            Spacer()
            TabBarButton(icon: "heart.fill", title: "Favoriler", tab: 1, selectedTab: $selectedTab)
            Spacer()
            TabBarButton(icon: "person.fill", title: "Profil", tab: 2, selectedTab: $selectedTab)
        }
        .padding(.horizontal, 25)
        .padding(.vertical, 12)
        .background(
            // Arka plan rengi (stroke yok)
            Color("AppBackgroundColor")
                .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: -2)
        )
        .ignoresSafeArea(edges: .bottom)
    }
}

// MARK: - Alt buton tasarımı
struct TabBarButton: View {
    let icon: String
    let title: String
    let tab: Int
    @Binding var selectedTab: Int
    
    // Renkleri burada kontrol edebilirsin:
    let selectedColor = Color("AppPrimaryTextColor")
    let unselectedColor = Color.gray.opacity(0.5)
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedTab = tab
            }
        }) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundColor(selectedTab == tab ? selectedColor : unselectedColor)
                
                Text(title)
                    .font(.caption2)
                    .fontWeight(selectedTab == tab ? .semibold : .regular)
                    .foregroundColor(selectedTab == tab ? selectedColor : unselectedColor)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

