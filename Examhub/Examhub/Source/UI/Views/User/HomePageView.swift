// Source/UI/Views/User/UserHomeView.swift
import SwiftUI

struct UserHomeView: View {
    @State private var vm = UserHomeViewModel()
    
    // Kullanıcı adını SessionManager'dan alıyoruz
    var userName: String {
        return SessionManager.shared.currentUserName ?? "Öğrenci"
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.96, green: 0.96, blue: 0.97)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    Spacer().frame(height: 20)
                    
                    // Header
                    Text("Hoş geldin \(userName)")
                        .font(.custom("Poppins-SemiBold", size: 24))
                        .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.4))
                    
                    Spacer().frame(height: 40)
                    
                    // Filters Stack
                    VStack(spacing: 24) {
                        
                        // 1. FAKÜLTE
                        FilterMenu(title: "Fakülte seçin",
                                   selection: $vm.selectedFaculty,
                                   options: vm.faculties,
                                   placeholder: "Mühendislik")
                        .onChange(of: vm.selectedFaculty) { _, _ in
                            vm.updateDepartments()
                        }
                        
                        // 2. BÖLÜM
                        FilterMenu(title: "Bölüm seçin",
                                   selection: $vm.selectedDepartment,
                                   options: vm.departments,
                                   placeholder: "Bilgisayar Mühendisliği")
                        .onChange(of: vm.selectedDepartment) { _, _ in
                            vm.updateCourses()
                        }
                        
                        // 3. DERS
                        FilterMenu(title: "Ders seçin",
                                   selection: $vm.selectedCourse,
                                   options: vm.courses,
                                   placeholder: "Nesne Yönelimli Programlama")
                        
                        // 4. SINAV TİPİ
                        FilterMenu(title: "Vize/Final/Büt",
                                   selection: $vm.selectedExamType,
                                   options: vm.examTypes,
                                   placeholder: "Vize")
                    }
                    .padding(.horizontal, 40)
                    
                    Spacer().frame(height: 40)
                    
                    // GETİR BUTTON
                    Button {
                        // Eğer kullanıcı hiçbir ders seçmediyse uyarı verebiliriz
                        // Ama şimdilik direkt arama yapıyoruz
                        vm.searchExams()
                    } label: {
                        if vm.isLoading {
                            ProgressView().tint(.white)
                        } else {
                            Text("Getir")
                                .font(.custom("Poppins-Medium", size: 16))
                        }
                    }
                    .foregroundColor(.white)
                    .frame(width: 220, height: 50)
                    .background(Color(red: 0.58, green: 0.5, blue: 0.9))
                    .cornerRadius(25)
                    .disabled(vm.isLoading)
                    
                    Spacer()
                }
            }
            .task {
                vm.loadFilterOptions()
            }
            // YÖNLENDİRME BURADA YAPILIYOR ⬇️
            // UserHomeView.swift dosyasının en altındaki navigationDestination bloğu:

            .navigationDestination(isPresented: $vm.showResults) {
                // EĞER SEÇİM BOŞSA -> Varsayılan olarak "Nesne Yönelimli Programlama" gönder
                // EĞER DOLUYSA -> Seçileni gönder
                DersSayfasiView(courseName: vm.selectedCourse.isEmpty ? "Nesne Yönelimli Programlama" : vm.selectedCourse)
            }
        }
    }
}

// MARK: - Yardımcı Bileşenler

// Filtre Menüsü
struct FilterMenu: View {
    var title: String
    @Binding var selection: String
    var options: [String]
    var placeholder: String
    
    var body: some View {
        VStack(spacing: 12) {
            Text(title)
                .font(.custom("Poppins-Medium", size: 16))
                .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.4))
            
            Menu {
                ForEach(options, id: \.self) { option in
                    Button(option) {
                        selection = option
                    }
                }
            } label: {
                HStack {
                    // Eğer seçim boşsa Placeholder, doluysa seçilen metni göster
                    Text(selection.isEmpty ? placeholder : selection)
                        .font(.custom("Poppins-Regular", size: 16))
                        .foregroundColor(selection.isEmpty ? .gray : .black)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color.white.opacity(0.8))
                .cornerRadius(25)
            }
        }
    }
}

#Preview {
    UserHomeView()
}
