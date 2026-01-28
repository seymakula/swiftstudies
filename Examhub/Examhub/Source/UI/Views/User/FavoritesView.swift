// Source/UI/Views/User/FavoritesView.swift
import SwiftUI

struct FavoritesView: View {
    // ViewModel'i buraya bağlıyoruz
    @State private var vm = FavoritesViewModel()
    
    @Environment(\.dismiss) var dismiss
    
    // DİKKAT: 'selectedTab' state'ini de kaldırdık çünkü artık gerekli değil.
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                // MARK: - Üst başlık
                HStack {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "arrow.left")
                            .foregroundColor(Color("AppPrimaryTextColor"))
                            .font(.system(size: 20, weight: .medium))
                    }
                    
                    Spacer()
                    
                    Text("Favoriler")
                        .font(.custom("Poppins-Medium", size: 20))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                    
                    Spacer()
                    
                    Image(systemName: "arrow.left")
                        .opacity(0)
                }
                .padding()
                
                // MARK: - Liste
                if vm.isLoading {
                    Spacer()
                    ProgressView()
                    Spacer()
                } else if vm.favorites.isEmpty {
                    Spacer()
                    Text("Henüz favorin yok.")
                        .foregroundColor(.gray)
                    Spacer()
                } else {
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(vm.favorites) { item in
                                // Detay Sayfasına Yönlendirme
                                NavigationLink(destination: ExamDetailView(examTitle: item.title)) {
                                    FavoriteCard(
                                        item: item,
                                        toggleFavorite: {
                                            withAnimation {
                                                vm.toggleFavorite(id: item.id)
                                            }
                                        }
                                    )
                                }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 4)
                    }
                }
                
                // DİKKAT: CustomTabBar BURADAN SİLİNDİ ❌
                // Spacer ekleyerek alttan biraz boşluk bırakabilirsin (TabBar'ın üstüne binmemesi için)
                Spacer()
            }
            .background(Color("AppBackgroundColor"))
            .ignoresSafeArea(edges: .bottom)
            .navigationBarHidden(true)
            // Sayfa açılınca verileri çek
            .task {
                vm.fetchFavorites()
            }
        }
    }
}

// MARK: - Favori Kart
struct FavoriteCard: View {
    var item: FavoriteItem
    var toggleFavorite: () -> Void
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(item.title)
                    .font(.custom("Poppins-Medium", size: 16))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                    .multilineTextAlignment(.leading)
                
                Text(item.examType)
                    .font(.custom("Poppins-Regular", size: 12))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                
                Text(item.topic)
                    .font(.custom("Poppins-Regular", size: 12))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                    .multilineTextAlignment(.leading)
            }
            Spacer()
            
            Button(action: toggleFavorite) {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.system(size: 20))
            }
            .buttonStyle(.plain)
        }
        .padding()
        .background(Color("AppButtonColor"))
        .cornerRadius(12)
    }
}

#Preview {
    FavoritesView()
}
