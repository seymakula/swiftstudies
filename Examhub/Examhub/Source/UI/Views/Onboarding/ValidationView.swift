// Source/UI/Views/Onboarding/ValidationView.swift
import SwiftUI

struct ValidationView: View {
    // ViewModel Entegrasyonu
    @State private var vm = ValidationViewModel()
    
    // Bu sayfa açılırken hangi e-posta için açıldığını bilmeli
    var email: String
    
    // Focus yönetimi UI'a özel olduğu için View'da kalır
    @FocusState private var focusedField: Int?
    
    // Başarılı olursa sayfayı kapatmak veya yönlendirmek için
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer().frame(height: 60)
            
            // Logo ve Başlıklar
            VStack(spacing: 20) {
                Image("AppLogo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100, height: 100)
                
                Text("DOĞRULAMA")
                    .font(.custom("Poppins-SemiBold", size: 28))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                
                Text("Lütfen \(email) adresine gelen\ndoğrulama kodunu giriniz.") // Email dinamik yapıldı
                    .font(.custom("Poppins-Regular", size: 16))
                    .foregroundColor(Color("AppSecondryTextColor")) // Senin kodunda "Secondry" yazılmış, aynen korudum.
                    .multilineTextAlignment(.center)
            }
            
            Spacer().frame(height: 40)
            
            // PIN Boxes
            HStack(spacing: 16) {
                ForEach(0..<4, id: \.self) { index in
                    TextField("", text: $vm.code[index]) // ViewModel'e bağlandı
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.center)
                        .font(.custom("Poppins-Medium", size: 20))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                        .frame(width: 60, height: 60)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(focusedField == index ? Color(red: 0.58, green: 0.5, blue: 0.9) : Color.gray.opacity(0.3), lineWidth: 1.5)
                        )
                        .focused($focusedField, equals: index)
                        .onChange(of: vm.code[index]) { _, newValue in // onChange syntax iOS 17 uyumlu
                             handleInput(at: index, newValue: newValue)
                        }
                }
            }
            
            Spacer().frame(height: 40)
            
            // Hata Mesajı
            if let error = vm.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .font(.custom("Poppins-Regular", size: 14))
                    .padding(.bottom, 10)
            }
            
            // Devam Et Button
            Button {
                vm.submitCode()
            } label: {
                ZStack {
                    if vm.isLoading {
                        ProgressView().tint(Color("AppPrimaryTextColor"))
                    } else {
                        Text("Devam Et")
                            .font(.custom("Poppins-Medium", size: 20))
                    }
                }
                .foregroundColor(Color("AppPrimaryTextColor"))
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(Color("AppSecondryColor"))
                .cornerRadius(8)
            }
            .disabled(!vm.isCodeComplete || vm.isLoading) // Kod tam değilse veya yükleniyorsa pasif
            .opacity((!vm.isCodeComplete || vm.isLoading) ? 0.6 : 1.0) // Pasifken biraz soluk olsun
            .padding(.horizontal, 24)
            
            Spacer()
        }
        .background(Color("AppBackgroundColor"))
        .onAppear {
            // ViewModel'e emaili ver
            vm.email = email
            // Klavyeyi aç
            focusedField = 0
        }
        // Doğrulama başarılı olduğunda
        .alert("Tebrikler!", isPresented: $vm.isVerified) {
            Button("Ana Sayfaya Git") {
                // Burada dismiss yapabiliriz veya AppRouter kullanabiliriz.
                // Şimdilik dismiss diyerek akışı tamamlıyoruz.
                dismiss()
            }
        } message: {
            Text("Hesabınız başarıyla doğrulandı.")
        }
    }
    
    // Senin yazdığın mantık (Aynen korundu, sadece vm.code'a erişiyor)
    private func handleInput(at index: Int, newValue: String) {
        let filtered = newValue.filter { $0.isNumber }
        
        if filtered.isEmpty {
            // Silme işlemi
            vm.code[index] = ""
            if index > 0 {
                focusedField = index - 1
            }
        } else {
            // Rakam girişi - sadece ilk karakteri al
            vm.code[index] = String(filtered.prefix(1))
            
            // Sonraki kutucuğa geç
            if index < vm.code.count - 1 {
                focusedField = index + 1
            } else {
                focusedField = nil // Son kutucukta klavyeyi kapat
                vm.submitCode() // İstersen son rakamı girince otomatik onayla
            }
        }
    }
}

// Preview için sahte data
#Preview {
    ValidationView(email: "test@examhub.com")
}
