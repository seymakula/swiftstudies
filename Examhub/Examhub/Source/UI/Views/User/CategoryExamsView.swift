// Source/UI/Views/User/CategoryExamsView.swift
import SwiftUI

struct CategoryExamsView: View {
    // ViewModel Entegrasyonu
    @State private var vm: CategoryExamsViewModel
    @Environment(\.dismiss) var dismiss
    
    // init ile dışarıdan Kategori İsmi alıyoruz
    init(categoryName: String = "Bilgisayar Bilimleri") {
        _vm = State(initialValue: CategoryExamsViewModel(categoryName: categoryName))
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color("AppBackgroundColor").ignoresSafeArea() // Assets kontrolü
                
                VStack(spacing: 20) {
                    
                    // MARK: - Üst Başlık
                    HStack {
                        Button(action: {
                            dismiss() // Geri tuşu aktif
                        }) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(Color("AppPrimaryTextColor"))
                                .font(.system(size: 18, weight: .medium))
                        }
                        
                        Spacer()
                        
                        Text(vm.categoryName)
                            .font(.custom("Poppins-SemiBold", size: 18))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                        
                        Spacer()
                        
                        Image(systemName: "chevron.left").opacity(0)
                    }
                    .padding(.horizontal)
                    .padding(.top, 16)
                    
                    // MARK: - Ders Kartları Listesi
                    if vm.isLoading {
                        Spacer()
                        ProgressView()
                        Spacer()
                    } else {
                        ScrollView {
                            VStack(spacing: 16) {
                                ForEach(vm.subjects, id: \.self) { subject in
                                    
                                    // DÜZELTME: Karta tıklayınca 'DersSayfasiView'a gidiyoruz
                                    // Böylece Vize/Final sınavlarını görebileceğiz.
                                    NavigationLink(destination: DersSayfasiView(courseName: subject)) {
                                        HStack {
                                            Text(subject)
                                                .font(.custom("Poppins-Medium", size: 16))
                                                .foregroundColor(Color("AppPrimaryTextColor"))
                                                .multilineTextAlignment(.leading)
                                            
                                            Spacer()
                                            
                                            // Favori Butonu
                                            Button(action: {
                                                vm.toggleFavorite(subject: subject)
                                            }) {
                                                Image(systemName: vm.isFavorite(subject) ? "star.fill" : "star")
                                                    .foregroundColor(.yellow)
                                                    .font(.system(size: 20))
                                            }
                                            .buttonStyle(.plain)
                                        }
                                        .padding()
                                        .frame(maxWidth: .infinity)
                                        .background(Color(red: 0.82, green: 0.84, blue: 1.0)) // Kart rengi
                                        .cornerRadius(16)
                                    }
                                }
                            }
                            .padding(.horizontal)
                            .padding(.top, 20)
                        }
                    }
                    
                    // MARK: - Alt Menü (TabBar)
                    // TabBarItem zaten başka dosyada tanımlı olduğu için burada tekrar tanımlamaya gerek yok.
                    // Eğer "Cannot find TabBarItem" hatası alırsan, aşağıya ekleyebilirsin ama çakışma olmamalı.
                    HStack {
                        // TabBarItem(icon: "house.fill", text: "Ana Ekran", isActive: true)
                        // Spacer()
                        // TabBarItem(icon: "heart", text: "Favoriler", isActive: false)
                        // Spacer()
                        // TabBarItem(icon: "person", text: "Profil", isActive: false)
                        
                        // NOT: Eğer TabBarItem projenin başka yerinde (UserHomeView vb.) private ise,
                        // buraya kopyalamak yerine Source/UI/Components/TabBarItem.swift diye yeni dosya açmalısın.
                        // Şimdilik hata vermemesi için basit ikon koyuyorum:
                        
                        VStack { Image(systemName: "house.fill"); Text("Ana Ekran").font(.caption) }
                        Spacer()
                        VStack { Image(systemName: "heart"); Text("Favoriler").font(.caption) }.opacity(0.5)
                        Spacer()
                        VStack { Image(systemName: "person"); Text("Profil").font(.caption) }.opacity(0.5)
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 12)
                    .foregroundColor(Color("AppPrimaryTextColor"))
                }
            }
            .task {
                vm.fetchSubjects()
            }
        }
        .navigationBarHidden(true)
    }
}

// DİKKAT: En alttaki 'struct TabBarItem' ve 'struct ExamDetailView' KISIMLARINI SİLDİM.
// Çünkü bunlar zaten projenin diğer dosyalarında var. Silmezsen "Invalid redeclaration" hatası alırsın.

#Preview {
    CategoryExamsView()
}
