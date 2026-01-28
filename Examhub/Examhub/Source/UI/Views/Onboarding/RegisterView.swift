// Source/UI/Views/Onboarding/RegisterView.swift
import SwiftUI

struct RegisterView: View {
    @State private var vm = RegisterViewModel()
    @State private var isSecurePassword = true
    @Environment(\.dismiss) var dismiss
    
    // Tasarımdaki Mor Renk
    let primaryColor = Color(red: 0.62, green: 0.59, blue: 0.96)
    
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            VStack(spacing: 25) {
                Spacer()
                
                // MARK: - Header
                Text("KAYDOL")
                    .font(.custom("Poppins-SemiBold", size: 24))
                    .foregroundColor(Color.black.opacity(0.7))
                    .padding(.bottom, 10)
                
                // MARK: - Inputs
                VStack(spacing: 15) {
                    // Ad Soyad
                    HStack {
                        Image(systemName: "person")
                            .foregroundColor(.gray)
                        TextField("Ad Soyad", text: $vm.fullName)
                            .font(.custom("Poppins-Regular", size: 16))
                    }
                    .padding()
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                    )
                    
                    // Email
                    HStack {
                        Image(systemName: "at")
                            .foregroundColor(.gray)
                        TextField("E-mail Adresiniz", text: $vm.email)
                            .font(.custom("Poppins-Regular", size: 16))
                            .textInputAutocapitalization(.never)
                            .keyboardType(.emailAddress)
                    }
                    .padding()
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                    )
                    
                    // Şifre
                    HStack {
                        Image(systemName: "lock")
                            .foregroundColor(.gray)
                        
                        if isSecurePassword {
                            SecureField("Şifre", text: $vm.password)
                                .font(.custom("Poppins-Regular", size: 16))
                        } else {
                            TextField("Şifre", text: $vm.password)
                                .font(.custom("Poppins-Regular", size: 16))
                        }
                        
                        Button {
                            isSecurePassword.toggle()
                        } label: {
                            Image(systemName: isSecurePassword ? "eye" : "eye.slash")
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                    )
                }
                .padding(.horizontal, 30)
                
                // Hata Mesajı
                if let error = vm.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.caption)
                }
                
                // MARK: - Kaydol Butonu
                Button {
                    vm.register()
                } label: {
                    if vm.isLoading {
                        ProgressView().tint(.white)
                    } else {
                        Text("Kaydol")
                            .font(.custom("Poppins-Medium", size: 16))
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 55)
                .background(primaryColor)
                .foregroundColor(.white)
                .cornerRadius(6)
                .padding(.horizontal, 30)
                .disabled(vm.isLoading)
                
                // Hesabınız var mı?
                Text("Hesabınız var mı?")
                    .font(.custom("Poppins-Regular", size: 14))
                    .foregroundColor(.gray.opacity(0.6))
                    .padding(.vertical, 10)
                
                // MARK: - Giriş Yap Butonu (Geri Dön)
                Button {
                    dismiss()
                } label: {
                    Text("Giriş Yap")
                        .font(.custom("Poppins-Medium", size: 16))
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(primaryColor)
                        .foregroundColor(.white)
                        .cornerRadius(6)
                }
                .padding(.horizontal, 30)
                
                Spacer()
            }
        }
        // Başarılı Kayıt Sonrası Direkt Giriş Yapma
        .alert("Başarılı", isPresented: $vm.isRegistered) {
            Button("Uygulamaya Gir") {
                // Kayıt olan kullanıcı adıyla oturum başlat
                SessionManager.shared.login(username: vm.fullName)
            }
        } message: {
            Text("Hesabınız oluşturuldu. Giriş yapılıyor...")
        }
    }
}
