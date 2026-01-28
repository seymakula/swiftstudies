// Source/UI/Views/User/UploadQuestionView.swift
import SwiftUI
import UniformTypeIdentifiers

struct UploadQuestionView: View {
    @State private var vm = UploadQuestionViewModel()
    @Environment(\.dismiss) var dismiss
    
    // Dosya seçici kontrolü
    @State private var showFilePicker = false

    var body: some View {
        ZStack {
            Color("AppBackgroundColor").ignoresSafeArea()
            
            VStack(spacing: 24) {
                
                // MARK: - Başlık
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                    }
                    Spacer()
                    Text("Sınav/Soru Gönder")
                        .font(.custom("Poppins-SemiBold", size: 20))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                    Spacer()
                    Image(systemName: "chevron.left").opacity(0)
                }
                .padding(.horizontal)
                .padding(.top, 16)
                
                // MARK: - Dosya yükleme kutusu
                VStack(spacing: 16) {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color("AppButtonColor").opacity(0.4), style: StrokeStyle(lineWidth: 1, dash: [6]))
                        .background(Color.white.opacity(0.5))
                        .overlay(
                            VStack(spacing: 16) {
                                Text("Yüklemek için dosya seçin.")
                                    .font(.custom("Poppins-Medium", size: 16))
                                    .foregroundColor(Color("AppPrimaryTextColor").opacity(0.7))
                                
                                Button(action: {
                                    showFilePicker = true
                                }) {
                                    HStack {
                                        Text("Dosya Ekle")
                                            .font(.custom("Poppins-Medium", size: 15))
                                        Image(systemName: "plus")
                                    }
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 10)
                                    .background(Color("AppButtonColor"))
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                                    .shadow(color: Color.black.opacity(0.1), radius: 3, y: 2)
                                }
                            }
                        )
                        .frame(height: 150)
                }
                .padding(.horizontal, 20)
                
                // MARK: - Yüklenecek dosyalar listesi
                VStack(alignment: .leading, spacing: 12) {
                    Text("Yüklenecek dosyalar (\(vm.uploadedFiles.count))")
                        .font(.custom("Poppins-SemiBold", size: 16))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                    
                    ScrollView {
                        VStack(spacing: 10) {
                            ForEach(vm.uploadedFiles, id: \.self) { file in
                                HStack {
                                    HStack(spacing: 10) {
                                        Image(systemName: file.hasSuffix(".pdf") ? "doc.text.fill" : "photo.fill")
                                            .font(.system(size: 20))
                                            .foregroundColor(Color("AppButtonColor"))
                                            .padding(8)
                                            .background(Color("AppButtonColor").opacity(0.2))
                                            .cornerRadius(8)
                                        
                                        Text(file)
                                            .font(.custom("Poppins-Medium", size: 15))
                                            .foregroundColor(Color("AppPrimaryTextColor"))
                                            .lineLimit(1)
                                    }
                                    
                                    Spacer()
                                    
                                    Button(action: {
                                        withAnimation {
                                            vm.removeFile(name: file)
                                        }
                                    }) {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(Color("AppPrimaryTextColor").opacity(0.6))
                                    }
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                                .shadow(color: Color.black.opacity(0.05), radius: 2, x: 0, y: 1)
                            }
                        }
                    }
                    // Yükseklik sınırını biraz azalttık ki buton yukarı çıksın
                    .frame(maxHeight: 180)
                }
                .padding(.horizontal, 20)
                
                // --- DEĞİŞİKLİK BURADA: Spacer'ı Kaldırdım ---
                // Eskiden burada Spacer() vardı, o yüzden buton en dibe iniyordu.
                // Şimdi onu kaldırdık, böylece buton listenin hemen altına gelecek.
                
                // Hata Mesajı
                if let error = vm.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.caption)
                }
                
                // MARK: - Yükleme Çubuğu ve Gönder Butonu
                VStack(spacing: 16) {
                    if vm.isUploading {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text("Yükleniyor...")
                                    .font(.custom("Poppins-Medium", size: 14))
                                    .foregroundColor(Color("AppPrimaryTextColor").opacity(0.7))
                                Spacer()
                                Text("\(Int(vm.uploadProgress * 100))%")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            
                            GeometryReader { geometry in
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.gray.opacity(0.2))
                                        .frame(height: 10)
                                    
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color("AppButtonColor"))
                                        .frame(width: geometry.size.width * CGFloat(vm.uploadProgress), height: 10)
                                        .animation(.linear, value: vm.uploadProgress)
                                }
                            }
                            .frame(height: 10)
                        }
                    }
                    
                    Button(action: {
                        vm.sendFiles()
                    }) {
                        HStack {
                            Text("Gönder")
                                .font(.custom("Poppins-Medium", size: 18))
                            Image(systemName: "paperplane.fill")
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(vm.uploadedFiles.isEmpty ? Color.gray : Color("AppButtonColor"))
                        .cornerRadius(14)
                        .shadow(color: Color.black.opacity(0.15), radius: 3, y: 2)
                    }
                    .disabled(vm.isUploading || vm.uploadedFiles.isEmpty)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20) // Alt boşluğu azalttım
                
                Spacer() // Kalan boşluğu en alta ittik
            }
        }
        .navigationBarHidden(true)
        .alert("Başarılı", isPresented: $vm.isCompleted) {
            Button("Tamam", role: .cancel) { }
        } message: {
            Text("Dosyalarınız başarıyla gönderildi.")
        }
        .fileImporter(
            isPresented: $showFilePicker,
            allowedContentTypes: [.pdf, .image, .text],
            allowsMultipleSelection: true
        ) { result in
            switch result {
            case .success(let urls):
                for url in urls {
                    let _ = url.startAccessingSecurityScopedResource()
                    vm.addSelectedFile(url: url)
                    url.stopAccessingSecurityScopedResource()
                }
            case .failure(let error):
                print("Dosya seçilemedi: \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    UploadQuestionView()
}
