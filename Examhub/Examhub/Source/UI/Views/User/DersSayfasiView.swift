// Source/UI/Views/User/DersSayfasiView.swift
import SwiftUI

struct DersSayfasiView: View {
    @State private var vm: DersSayfasiViewModel
    @Environment(\.dismiss) var dismiss
    
    init(courseName: String = "Veri Tabanı Yönetimi") {
        _vm = State(initialValue: DersSayfasiViewModel(courseName: courseName))
    }
    
    var body: some View {
        NavigationStack {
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
                        
                        Text(vm.courseName)
                            .font(.custom("Poppins-SemiBold", size: 18))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                            .multilineTextAlignment(.center)
                            .lineLimit(1)
                        
                        Spacer()
                        
                        Image(systemName: "chevron.left").opacity(0)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 20)
                    
                    // MARK: - Dosya Listesi
                    if vm.isLoading {
                        Spacer()
                        ProgressView()
                        Spacer()
                    } else if vm.exams.isEmpty {
                        Spacer()
                        Text("Bu derse ait dosya bulunamadı.")
                            .foregroundColor(.gray)
                        Spacer()
                    } else {
                        ScrollView {
                            VStack(spacing: 12) {
                                ForEach(vm.exams) { file in
                                    // Dosyaya tıklayınca Detay/İndirme sayfasına git
                                    NavigationLink(destination: ExamDetailView(examTitle: file.examType)) {
                                        FileRowView(fileName: file.examType, size: "\(file.duration) MB")
                                    }
                                }
                            }
                            .padding(.top, 10)
                        }
                    }
                    
                    Spacer()
                }
            }
            .navigationBarHidden(true)
            .task {
                vm.fetchExams()
            }
        }
    }
}

// MARK: - PDF Dosya Görünümü (Satır Tasarımı)
struct FileRowView: View {
    let fileName: String
    let size: String
    
    var body: some View {
        HStack(spacing: 16) {
            // PDF İkonu
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.red.opacity(0.1)) // Kırmızımsı arka plan
                    .frame(width: 50, height: 50)
                
                Image(systemName: "doc.text.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.red)
            }
            
            // Dosya Bilgileri
            VStack(alignment: .leading, spacing: 4) {
                Text(fileName)
                    .font(.custom("Poppins-Medium", size: 15))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                    .lineLimit(1)
                    .truncationMode(.middle) // Uzun isimleri ortadan kısalt (abc...xyz.pdf)
                
                Text(size)
                    .font(.custom("Poppins-Regular", size: 12))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            // İndir / Görüntüle İkonu
            Image(systemName: "arrow.down.circle")
                .font(.system(size: 22))
                .foregroundColor(Color("AppPrimaryTextColor").opacity(0.6))
        }
        .padding(12)
        .background(Color.white) // Beyaz kart
        .cornerRadius(16)
        .padding(.horizontal, 24)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2) // Hafif gölge
    }
}

#Preview {
    DersSayfasiView()
}
