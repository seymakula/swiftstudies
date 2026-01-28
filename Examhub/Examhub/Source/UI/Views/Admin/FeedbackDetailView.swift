// Source/UI/Views/Admin/FeedbackDetailView.swift
import SwiftUI

struct FeedbackDetailView: View {
    // ViewModel'i @State ile tanımlıyoruz
    @State private var vm: FeedbackDetailViewModel
    
    @Environment(\.dismiss) var dismiss
    
    // init metodu ile ViewModel'i başlatıyoruz
    init(feedback: Feedback) {
        _vm = State(initialValue: FeedbackDetailViewModel(feedback: feedback))
    }
    
    var body: some View {
        ZStack {
            Color("AppBackgroundColor") // Assets kontrolü
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                
                // MARK: - Üst başlık ve geri ok
                HStack {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "arrow.left")
                            .font(.title3)
                            .foregroundColor(Color("AppPrimaryTextColor"))
                    }
                    Spacer()
                    Text("Geri Bildirim Detayı")
                        .font(.custom("Poppins-Medium", size: 20))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                    Spacer()
                    Image(systemName: "arrow.left").opacity(0)
                }
                
                // MARK: - E-posta alanı
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color("AppSecondryColor"), lineWidth: 1)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color("AppSecondSearchbarColor"))
                    )
                    .overlay(
                        // ARTIK VM ÜZERİNDEN ALIYORUZ
                        Text(vm.feedback.email)
                            .font(.custom("Poppins-Regular", size: 14))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                            .padding(.horizontal)
                    )
                    .compositingGroup()
                    .frame(height: 45)
                    .shadow(color: Color("AppSecondryColor").opacity(0.2), radius: 4, x: 0, y: 3)
                
                // MARK: - Konu / Tarih Etiketi
                Text("Tarih")
                    .font(.custom("Poppins-Medium", size: 16))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                    .padding(.leading, 4)
                
                // MARK: - Tarih Kutusu
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color("AppSecondryColor"), lineWidth: 1)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color("AppSecondSearchbarColor"))
                    )
                    .overlay(
                        // LOGIC: ViewModel içindeki formatlanmış tarihi kullanıyoruz
                        Text(vm.formattedDate)
                            .font(.custom("Poppins-Regular", size: 14))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                            .padding(.horizontal)
                    )
                    .compositingGroup()
                    .frame(height: 45)
                    .shadow(color: Color("AppSecondryColor").opacity(0.2), radius: 4, x: 0, y: 3)
                
                // MARK: - Geri bildirim Etiketi
                Text("Geri Bildirim")
                    .font(.custom("Poppins-Medium", size: 16))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                    .padding(.leading, 4)
                
                // MARK: - Mesaj Kutusu
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color("AppSecondryColor"), lineWidth: 1)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color("AppSecondSearchbarColor"))
                    )
                    .overlay(
                        ScrollView {
                            // VM ÜZERİNDEN MESAJ
                            Text(vm.feedback.message)
                                .font(.custom("Poppins-Regular", size: 14))
                                .foregroundColor(Color("AppPrimaryTextColor"))
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    )
                    .compositingGroup()
                    .frame(height: 200)
                    .shadow(color: Color("AppSecondryColor").opacity(0.2), radius: 4, x: 0, y: 3)
                
                Spacer()
                
                // (Opsiyonel) Okundu Butonu - İleride aktif edilebilir
                /*
                Button("Okundu Olarak İşaretle") {
                    vm.markAsRead()
                }
                .buttonStyle(.bordered)
                .frame(maxWidth: .infinity)
                */
            }
            .padding(.horizontal, 25)
            .padding(.top, 20)
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    FeedbackDetailView(feedback: Feedback(
        id: UUID(),
        email: "test@examhub.com",
        message: "Test mesajı...",
        date: Date()
    ))
}
