// Source/UI/Views/Onboarding/LoginView.swift
import SwiftUI

struct LoginView: View {
    // ViewModel Bağlantısı
    @State private var vm = LoginViewModel()
    @State private var isSecurePassword = true
    
    // Tasarımdaki Mor Renk (Assets'te varsa oradan çekebilirsin)
    let primaryColor = Color(red: 0.62, green: 0.59, blue: 0.96) // #9F96F5 benzeri
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.white.ignoresSafeArea()
                
                VStack(spacing: 25) {
                    Spacer()
                    
                    // MARK: - Header
                    Text("KULLANICI GİRİŞİ")
                        .font(.custom("Poppins-SemiBold", size: 24))
                        .foregroundColor(Color.black.opacity(0.7))
                        .padding(.bottom, 10)
                    
                    // MARK: - Inputs
                    VStack(spacing: 15) {
                        // Username Field
                        HStack {
                            Image(systemName: "person")
                                .foregroundColor(.gray)
                            TextField("Username", text: $vm.username)
                                .font(.custom("Poppins-Regular", size: 16))
                                .textInputAutocapitalization(.never)
                        }
                        .padding()
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 6)
                                .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                        )
                        
                        // Password Field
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
                        
                        // Beni Hatırla & Şifremi Unuttum
                        HStack {
                            Button {
                                vm.rememberMe.toggle()
                            } label: {
                                HStack(spacing: 5) {
                                    Image(systemName: vm.rememberMe ? "checkmark.square" : "square")
                                    Text("Beni Hatırla")
                                        .font(.custom("Poppins-Regular", size: 12))
                                }
                                .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            // Şifremi Unuttum Sayfasına Git
                            NavigationLink {
                                ForgotPasswordView()
                                    .navigationBarBackButtonHidden(true)
                            } label: {
                                Text("şifremi unuttum")
                                    .font(.custom("Poppins-Regular", size: 12))
                                    .foregroundColor(.gray.opacity(0.7))
                            }
                        }
                    }
                    .padding(.horizontal, 30)
                    
                    // Hata Mesajı
                    if let error = vm.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                    
                    // MARK: - Giriş Yap Butonu
                    Button {
                        // Klavyeyi kapat
                        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                        vm.login() // ViewModel fonksiyonu
                    } label: {
                        if vm.isLoading {
                            ProgressView().tint(.white)
                        } else {
                            Text("Giriş Yap")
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
                    
                    // Veya
                    Text("veya")
                        .font(.custom("Poppins-Regular", size: 14))
                        .foregroundColor(.gray.opacity(0.6))
                        .padding(.vertical, 10)
                    
                    // MARK: - Kaydol Butonu (Navigation)
                    NavigationLink {
                        RegisterView()
                            .navigationBarBackButtonHidden(true)
                    } label: {
                        Text("Kaydol")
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
        }
    }
}

#Preview {
    LoginView()
}
