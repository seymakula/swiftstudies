// Source/UI/Views/User/ExamDetailView.swift
import SwiftUI

struct ExamDetailView: View {
    let fileName: String
    @Environment(\.dismiss) var dismiss
    
    // Eski kodlarla uyumlu olması için init'i böyle ayarlıyoruz
    init(examTitle: String) {
        self.fileName = examTitle
    }
    
    var body: some View {
        ZStack {
            Color("AppBackgroundColor").ignoresSafeArea()
            
            VStack(spacing: 24) {
                
                // MARK: - Header
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                    }
                    Spacer()
                    Text("Dosya Önizleme")
                        .font(.custom("Poppins-SemiBold", size: 18))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                    Spacer()
                    Image(systemName: "chevron.left").opacity(0)
                }
                .padding(.horizontal)
                .padding(.top, 16)
                
                Spacer()
                
                // MARK: - Dosya İkonu ve Bilgisi
                VStack(spacing: 20) {
                    ZStack {
                        Circle()
                            .fill(Color("AppButtonColor").opacity(0.3))
                            .frame(width: 120, height: 120)
                        
                        Image(systemName: "doc.text.fill")
                            .font(.system(size: 50))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                    }
                    
                    Text(fileName)
                        .font(.custom("Poppins-SemiBold", size: 22))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    Text("PDF Dosyası • 2.4 MB")
                        .font(.custom("Poppins-Regular", size: 14))
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                // MARK: - Aksiyon Butonları
                VStack(spacing: 16) {
                    // Görüntüle Butonu
                    Button(action: {
                        print("PDF Açılıyor...")
                    }) {
                        Text("Dosyayı Aç")
                            .font(.custom("Poppins-Medium", size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 55)
                            .background(Color("AppSecondryColor")) // Mor renk
                            .cornerRadius(12)
                    }
                    
                    // İndir Butonu
                    Button(action: {
                        print("İndiriliyor...")
                    }) {
                        HStack {
                            Image(systemName: "square.and.arrow.down")
                            Text("Cihaza Kaydet")
                        }
                        .font(.custom("Poppins-Medium", size: 16))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(Color("AppButtonColor"))
                        .cornerRadius(12)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 30)
            }
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    ExamDetailView(examTitle: "2023_Vize_Notlari.pdf")
}
