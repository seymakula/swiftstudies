// Source/UI/Views/User/EditProfileView.swift
import SwiftUI
import PhotosUI

struct EditProfileView: View {
    @State private var vm = EditProfileViewModel()
    @Environment(\.dismiss) var dismiss
    
    // Şifre görünürlükleri
    @State private var isCurrentPasswordVisible = false
    @State private var isNewPasswordVisible = false
    
    // Fotoğraf Seçici
    @State private var selectedItem: PhotosPickerItem? = nil
    @State private var selectedImageData: Data? = nil
    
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
                        
                        Text("Profilimi Düzenle")
                            .font(.custom("Poppins-SemiBold", size: 18))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                        
                        Spacer()
                        
                        // Kaydet Butonu
                        if vm.isLoading {
                            ProgressView()
                        } else {
                            Button("Kaydet") {
                                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                                vm.saveProfile(imageData: selectedImageData)
                            }
                            .font(.custom("Poppins-Medium", size: 16))
                            .foregroundColor(Color("AppSecondryColor"))
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 16)
                    
                    // MARK: - Profil Fotoğrafı
                    ZStack(alignment: .bottomTrailing) {
                        if let selectedImageData, let uiImage = UIImage(data: selectedImageData) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 120, height: 120)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color("AppSecondryColor"), lineWidth: 2))
                                .shadow(radius: 3)
                        } else {
                            Image(systemName: "person.crop.circle.fill")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .foregroundColor(.gray.opacity(0.3))
                                .frame(width: 120, height: 120)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color("AppSecondryColor"), lineWidth: 2))
                                .shadow(radius: 3)
                        }
                        
                        PhotosPicker(selection: $selectedItem, matching: .images, photoLibrary: .shared()) {
                            Image(systemName: "pencil")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.white)
                                .padding(10)
                                .background(Color("AppPrimaryTextColor"))
                                .clipShape(Circle())
                                .shadow(radius: 3)
                        }
                        .offset(x: 6, y: 6)
                        .onChange(of: selectedItem) { newItem in
                            Task {
                                if let data = try? await newItem?.loadTransferable(type: Data.self) {
                                    selectedImageData = data
                                }
                            }
                        }
                    }
                    .padding(.top, 8)
                    
                    // MARK: - Form Alanları
                    VStack(alignment: .leading, spacing: 16) {
                        
                        // Kullanıcı Adı
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Kullanıcı Adı")
                                .font(.custom("Poppins-Medium", size: 14))
                                .foregroundColor(Color("AppPrimaryTextColor"))
                            
                            TextField("", text: $vm.username)
                                .font(.custom("Poppins-Regular", size: 14))
                                .padding()
                                .background(Color("AppSecondSearchbarColor"))
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color("AppSecondryColor"), lineWidth: 1)
                                )
                        }
                        
                        // ✅ GERİ GELDİ: Mevcut Şifre
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Mevcut Şifre")
                                .font(.custom("Poppins-Medium", size: 14))
                                .foregroundColor(Color("AppPrimaryTextColor"))
                            
                            HStack {
                                if isCurrentPasswordVisible {
                                    TextField("Mevcut şifreniz", text: $vm.currentPassword)
                                        .font(.custom("Poppins-Regular", size: 14))
                                } else {
                                    SecureField("Mevcut şifreniz", text: $vm.currentPassword)
                                        .font(.custom("Poppins-Regular", size: 14))
                                }
                                
                                Button(action: {
                                    isCurrentPasswordVisible.toggle()
                                }) {
                                    Image(systemName: isCurrentPasswordVisible ? "eye.slash" : "eye")
                                        .foregroundColor(Color("AppPrimaryTextColor"))
                                }
                            }
                            .padding()
                            .background(Color("AppSecondSearchbarColor"))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color("AppSecondryColor"), lineWidth: 1)
                            )
                        }
                        
                        // Yeni Şifre
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Yeni Şifre")
                                .font(.custom("Poppins-Medium", size: 14))
                                .foregroundColor(Color("AppPrimaryTextColor"))
                            
                            HStack {
                                if isNewPasswordVisible {
                                    TextField("Yeni şifre (İsteğe bağlı)", text: $vm.newPassword)
                                        .font(.custom("Poppins-Regular", size: 14))
                                } else {
                                    SecureField("Yeni şifre (İsteğe bağlı)", text: $vm.newPassword)
                                        .font(.custom("Poppins-Regular", size: 14))
                                }
                                
                                Button(action: {
                                    isNewPasswordVisible.toggle()
                                }) {
                                    Image(systemName: isNewPasswordVisible ? "eye.slash" : "eye")
                                        .foregroundColor(Color("AppPrimaryTextColor"))
                                }
                            }
                            .padding()
                            .background(Color("AppSecondSearchbarColor"))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color("AppSecondryColor"), lineWidth: 1)
                            )
                        }
                        
                        // Hata Mesajı
                        if let error = vm.errorMessage {
                            Text(error)
                                .foregroundColor(.red)
                                .font(.caption)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 16)
                    
                    Spacer()
                }
            }
            .navigationBarHidden(true)
            .alert("Başarılı", isPresented: $vm.isSaved) {
                Button("Tamam") { dismiss() }
            } message: {
                Text("Profiliniz güncellendi.")
            }
        }
    }
}

#Preview {
    EditProfileView()
}
