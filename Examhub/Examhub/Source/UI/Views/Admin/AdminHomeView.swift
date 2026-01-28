// Source/UI/Views/Admin/AdminHomeView.swift
import SwiftUI

struct AdminHomeView: View {
    // ViewModel bağlantısı
    @State private var viewModel = AdminHomeViewModel()
    
    var body: some View {
        NavigationStack { // Navigasyonun çalışması için gerekli
            ScrollView {
                VStack(spacing: 28) {
                    
                    // MARK: - Başlık
                    Text("Hoş geldin Admin")
                        .font(.custom("Poppins-SemiBold", size: 22))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                        .padding(.top, 30)
                    
                    // MARK: - Sayaç Kutuları
                    if viewModel.isLoading {
                        ProgressView()
                            .frame(height: 70)
                    } else {
                        HStack(spacing: 20) {
                            StatBoxView(number: "\(viewModel.stats.questionCount)", title: "Soru sayısı")
                            StatBoxView(number: "\(viewModel.stats.examCount)", title: "Sınav sayısı")
                            StatBoxView(number: "\(viewModel.stats.userCount)", title: "Kullanıcı sayısı")
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    // MARK: - Yönetim Butonları
                    VStack(spacing: 14) {
                        
                        // 1. Sınav Yönetimi
                        NavigationLink(destination: ExamsView()) {
                            AdminButton(icon: "book.closed", title: "Sınav ekle/sil")
                        }
                        
                        // 2. Soru Yönetimi
                        NavigationLink(destination: Text("Soru Bankası Sayfası")) {
                            AdminButton(icon: "doc.text", title: "Soru ekle/sil")
                        }
                        
                        // 3. Kullanıcı Yönetimi
                        NavigationLink(destination: UsersView()) {
                            AdminButton(icon: "person.2", title: "Kullanıcıları yönet")
                        }
                        
                        // 4. Geri Bildirim
                        NavigationLink(destination: AdminFeedbackView()) {
                            AdminButton(icon: "bubble.left.and.bubble.right", title: "Geri bildirimleri yönet")
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer()
                }
            }
            .background(Color("AppBackgroundColor").ignoresSafeArea()) // Varsa background rengin
            .task {
                // Sayfa açılınca verileri çek
                await viewModel.fetchDashboardStats()
            }
        }
    }
}

// MARK: - Yardımcı Bileşenler

struct StatBoxView: View {
    var number: String
    var title: String
    
    var body: some View {
        VStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.gray.opacity(0.1))
                .frame(width: 100, height: 70)
                .overlay(
                    Text(number)
                        .font(.custom("Poppins-SemiBold", size: 20))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                        .minimumScaleFactor(0.8)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                )
            
            Text(title)
                .font(.custom("Poppins-Medium", size: 12))
                .foregroundColor(Color("AppPrimaryTextColor"))
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
    }
}

struct AdminButton: View {
    var icon: String
    var title: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(Color("AppPrimaryTextColor"))
                .frame(width: 24)
            
            Text(title)
                .font(.custom("Poppins-Medium", size: 16))
                .foregroundColor(Color("AppPrimaryTextColor"))
            
            Spacer()
            
            Image(systemName: "arrow.right")
                .font(.system(size: 16))
                .foregroundColor(Color("AppPrimaryTextColor"))
        }
        .padding()
        .frame(maxWidth: .infinity)
        // Eğer AppButtonColor yoksa hata vermemesi için alternatif ekledim:
        .background(Color("AppButtonColor"))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(Color.gray.opacity(0.2), lineWidth: 1)
        )
        .cornerRadius(12)
    }
}

#Preview {
    AdminHomeView()
}
