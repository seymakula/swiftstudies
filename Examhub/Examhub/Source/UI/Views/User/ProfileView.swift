// Source/UI/Views/User/ProfileView.swift
import SwiftUI

struct ProfileView: View {
    @State private var vm = ProfileViewModel()
    @Environment(\.dismiss) var dismiss
    
    // ✅ DÜZELTME 1: SessionManager'ı buraya @State olarak ekliyoruz.
    // Böylece fotoğraf değiştiğinde sayfa bunu algılayıp kendini yenileyecek.
    @State private var session = SessionManager.shared
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color("AppBackgroundColor").ignoresSafeArea()
                
                VStack(spacing: 20) {
                    
                    // MARK: - Üst Başlık
                    HStack {
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(Color("AppPrimaryTextColor"))
                                .font(.system(size: 18, weight: .medium))
                        }
                        Spacer()
                        Text("Profilim")
                            .font(.custom("Poppins-SemiBold", size: 18))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                        Spacer()
                        Image(systemName: "chevron.left").opacity(0)
                    }
                    .padding(.horizontal)
                    .padding(.top, 16)
                    
                    // MARK: - Profil Fotoğrafı ve Bilgiler
                    if let user = vm.user {
                        VStack(spacing: 8) {
                            
                            // ✅ DÜZELTME 2: 'session.currentUserImageData' kullanıyoruz
                            if let imageData = session.currentUserImageData,
                               let uiImage = UIImage(data: imageData) {
                                // Kullanıcının seçtiği fotoğraf
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 120, height: 120)
                                    .clipShape(Circle())
                                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                                    .shadow(radius: 3)
                            } else {
                                // Varsayılan ikon
                                Image(systemName: "person.crop.circle.fill")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .foregroundColor(.gray.opacity(0.3))
                                    .frame(width: 120, height: 120)
                                    .clipShape(Circle())
                                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                                    .shadow(radius: 3)
                            }
                            
                            Text(user.username)
                                .font(.custom("Poppins-SemiBold", size: 18))
                                .foregroundColor(Color("AppPrimaryTextColor"))
                            
                            Text(user.email)
                                .font(.custom("Poppins-Regular", size: 14))
                                .foregroundColor(Color("AppSecondTextColor"))
                        }
                        .padding(.top, 16)
                    }
                    
                    // MARK: - Buton Listesi
                    VStack(spacing: 12) {
                        // 1. Profil Düzenle
                        NavigationLink(destination: EditProfileView()) {
                            ProfileButtonContent(icon: "pencil", title: "Profilimi düzenle")
                        }
                        
                        // 2. Sınav Gönder
                        NavigationLink(destination: UploadQuestionView()) {
                            ProfileButtonContent(icon: "doc.text", title: "Sınav/soru gönder")
                        }
                        
                        // 3. Geri Bildirim Gönder
                        Button {
                            vm.showFeedback = true
                        } label: {
                            ProfileButtonContent(icon: "bubble.left.and.bubble.right", title: "Geri bildirim gönder")
                        }
                        
                        // 4. Hesabımı Sil
                        Button {
                            vm.deleteAccount()
                        } label: {
                            ProfileButtonContent(icon: "person.crop.circle.badge.xmark", title: "Hesabımı sil")
                        }
                        
                        // 5. Çıkış Yap
                        Button {
                            vm.logout()
                        } label: {
                            ProfileButtonContent(icon: "arrow.left.square", title: "Çıkış yap")
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 16)
                    
                    Spacer()
                }
            }
            // Geri Bildirim Sayfasına Yönlendirme
            .navigationDestination(isPresented: $vm.showFeedback) {
                FeedbackView()
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            vm.fetchUserProfile()
        }
    }
}

// 🔹 Buton İçeriği
struct ProfileButtonContent: View {
    var icon: String
    var title: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(Color("AppPrimaryTextColor"))
                .font(.system(size: 18))
                .frame(width: 24)
            
            Text(title)
                .font(.custom("Poppins-Medium", size: 15))
                .foregroundColor(Color("AppPrimaryTextColor"))
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(Color("AppPrimaryTextColor"))
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color("AppButtonColor"))
        .cornerRadius(12)
    }
}

// Eski ProfileButton (Geriye uyumluluk için)
struct ProfileButton: View {
    var icon: String
    var title: String
    
    var body: some View {
        ProfileButtonContent(icon: icon, title: title)
    }
}

#Preview {
    ProfileView()
}
