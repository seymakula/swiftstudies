//
//  ForgotPasswordView.swift
//  Examhub
//
//  Created by ŞEYMA on 6.12.2025.
//


// Source/UI/Views/Onboarding/ForgotPasswordView.swift
import SwiftUI

struct ForgotPasswordView: View {
    @State private var vm = ForgotPasswordViewModel()
    @Environment(\.dismiss) var dismiss // Geri dönmek için
    
    // Tasarımdaki Mor Renk
    let primaryColor = Color(red: 0.62, green: 0.59, blue: 0.96)
    
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                Spacer().frame(height: 40)
                
                // MARK: - İkon ve Başlıklar
                VStack(spacing: 20) {
                    // Kilit İkonu
                    Image(systemName: "lock.fill")
                        .font(.system(size: 60))
                        .foregroundColor(primaryColor.opacity(0.8))
                        .padding()
                        .background(primaryColor.opacity(0.1))
                        .cornerRadius(20)
                    
                    Text("Şifremi Unuttum")
                        .font(.custom("Poppins-SemiBold", size: 24))
                        .foregroundColor(Color.black.opacity(0.8))
                    
                    Text("E-mail adresinizi girin. Şifre sıfırlama bağlantısını size göndereceğiz.")
                        .font(.custom("Poppins-Regular", size: 14))
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }
                
                // MARK: - Input Alanı
                VStack(spacing: 15) {
                    HStack {
                        Image(systemName: "envelope")
                            .foregroundColor(.gray)
                        
                        TextField("E-mail adresiniz", text: $vm.email)
                            .font(.custom("Poppins-Regular", size: 16))
                            .textInputAutocapitalization(.never)
                            .keyboardType(.emailAddress)
                    }
                    .padding()
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                    )
                    
                    // Hata Mesajı
                    if let error = vm.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .font(.caption)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding(.horizontal, 30)
                
                // MARK: - Devam Et Butonu
                Button {
                    // Klavyeyi kapat
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                    vm.sendResetLink()
                } label: {
                    if vm.isLoading {
                        ProgressView().tint(.white)
                    } else {
                        Text("Devam Et")
                            .font(.custom("Poppins-Medium", size: 16))
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 55)
                .background(primaryColor)
                .foregroundColor(.white)
                .cornerRadius(8)
                .padding(.horizontal, 30)
                .disabled(vm.isLoading)
                
                Spacer()
                
                // MARK: - Giriş Ekranına Dön
                Button {
                    dismiss()
                } label: {
                    Text("Giriş ekranına dön")
                        .font(.custom("Poppins-Medium", size: 14))
                        .foregroundColor(.gray)
                }
                .padding(.bottom, 20)
            }
        }
        // Başarılı Olduğunda Alert
        .alert("E-posta Gönderildi", isPresented: $vm.isSuccess) {
            Button("Tamam") {
                dismiss() // Giriş ekranına geri dön
            }
        } message: {
            Text("Şifre sıfırlama talimatları \(vm.email) adresine gönderildi.")
        }
    }
}

#Preview {
    ForgotPasswordView()
}
