// Source/UI/Views/Admin/ExamsView.swift
import SwiftUI

struct ExamsView: View {
    @State private var viewModel = AdminExamsViewModel()
    @Environment(\.dismiss) var dismiss
    @State private var showAddExam = false // Yeni sınav sayfası için
    
    var body: some View {
        VStack(spacing: 16) {
            
            // Header
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "arrow.left")
                        .foregroundColor(Color("AppPrimaryTextColor"))
                }
                Spacer()
                Text("Sınavlar")
                    .font(.custom("Poppins-SemiBold", size: 20))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                Spacer()
                // Tasarım dengesi için görünmez ikon
                Image(systemName: "arrow.left").opacity(0)
            }
            .padding(.horizontal)
            .padding(.top, 10)
            
            // Search Bar
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                TextField("Sınav ara", text: $viewModel.searchText)
                    .autocorrectionDisabled()
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(20)
            .padding(.horizontal)
            
            // Liste
            if viewModel.isLoading {
                Spacer()
                ProgressView()
                Spacer()
            } else {
                ScrollView {
                    VStack(spacing: 12) {
                        // Filtrelenmiş listeyi gösteriyoruz
                        ForEach(viewModel.filteredExams) { exam in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(exam.courseName)
                                        .font(.custom("Poppins-SemiBold", size: 16))
                                        .foregroundColor(Color("AppPrimaryTextColor"))
                                    
                                    Text("\(exam.examType) • \(exam.duration) dk")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                
                                // Silme Butonu
                                Button(action: { viewModel.deleteExam(id: exam.id) }) {
                                    Image(systemName: "trash")
                                        .foregroundColor(.red)
                                }
                            }
                            .padding()
                            // Eğer Assets renklerin yoksa hata vermemesi için alternatifler:
                            .background(Color("AppButtonColor")) // veya Color.white
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color("AppSecondryCaolor"), lineWidth: 1) // veya Color.gray
                            )
                            .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            
            // Ekle Butonu
            Button(action: { showAddExam.toggle() }) {
                HStack {
                    Text("Yeni sınav ekle")
                        .foregroundColor(Color("AppPrimaryTextColor"))
                    Spacer()
                    Image(systemName: "plus")
                        .foregroundColor(Color("AppPrimaryTextColor"))
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(18)
                .shadow(radius: 2)
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
        .navigationBarHidden(true)
        .background(Color("AppBackgroundColor").ignoresSafeArea()) // veya Color.white
        
        // Sayfa açıldığında verileri çek
        .task {
            viewModel.fetchExams()
        }
        
        // Ekleme Sayfası (Sheet)
        .sheet(isPresented: $showAddExam) {
            AddExamSheet(viewModel: viewModel)
        }
    }
}

// Alt Sayfa: Sınav Ekleme
struct AddExamSheet: View {
    var viewModel: AdminExamsViewModel
    @Environment(\.dismiss) var dismiss
    
    @State private var course = ""
    @State private var type = "Vize"
    @State private var durationStr = "60"
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Yeni Sınav Oluştur")
                .font(.headline)
                .padding(.top)
            
            TextField("Ders Adı (Örn: Matematik)", text: $course)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            Picker("Sınav Tipi", selection: $type) {
                Text("Vize").tag("Vize")
                Text("Final").tag("Final")
                Text("Bütünleme").tag("Bütünleme")
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            
            HStack {
                Text("Süre (dk):")
                TextField("60", text: $durationStr)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
            }
            .padding(.horizontal)
            
            Button("Kaydet") {
                if let duration = Int(durationStr) {
                    viewModel.addExam(course: course, type: type, duration: duration)
                    dismiss()
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(course.isEmpty)
            .padding(.top)
            
            Spacer()
        }
        .presentationDetents([.medium])
    }
}

#Preview {
    ExamsView()
}
