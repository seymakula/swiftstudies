// Source/UI/Views/Admin/AdminFeedbackView.swift
import SwiftUI

struct AdminFeedbackView: View {
    @State private var viewModel = AdminFeedbackViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color("AppBackgroundColor").ignoresSafeArea() // Assets kontrolü
            
            VStack(alignment: .leading, spacing: 16) {
                
                // MARK: - Özel Üst Başlık
                HStack {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                    }
                    
                    Spacer()
                    
                    Text("Geri Bildirimler")
                        .font(.custom("Poppins-SemiBold", size: 18))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                    
                    Spacer()
                    
                    Image(systemName: "chevron.left").opacity(0)
                }
                .padding(.horizontal)
                .padding(.top, 16)
                
                // MARK: - Liste
                if viewModel.isLoading {
                    Spacer()
                    ProgressView()
                    Spacer()
                } else if viewModel.feedbacks.isEmpty {
                    Spacer()
                    Text("Henüz geri bildirim yok.")
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.gray)
                    Spacer()
                } else {
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(viewModel.feedbacks) { feedback in
                                HStack {
                                    Text(feedback.email)
                                        .font(.custom("Poppins-Regular", size: 14))
                                        .foregroundColor(Color("AppPrimaryTextColor"))
                                        .padding(.leading, 8)
                                        .lineLimit(1)
                                    
                                    Spacer()
                                    
                                    HStack(spacing: 12) {
                                        // Detay Butonu
                                        NavigationLink(destination: FeedbackDetailView(feedback: feedback)) {
                                            Image(systemName: "eye")
                                                .foregroundColor(Color("AppPrimaryTextColor"))
                                        }
                                        
                                        // Sil Butonu
                                        Button(action: {
                                            withAnimation {
                                                viewModel.deleteFeedback(id: feedback.id)
                                            }
                                        }) {
                                            Image(systemName: "trash")
                                                .foregroundColor(.red.opacity(0.8))
                                        }
                                    }
                                    .padding(.trailing, 8)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(Color("AppButtonColor")) // Assets kontrolü
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color("AppSecondryColor"), lineWidth: 1) // Assets kontrolü
                                )
                                .cornerRadius(10)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                    }
                }
            }
        }
        .navigationBarHidden(true)
        // Sayfa açıldığında verileri çek
        .task {
            viewModel.fetchFeedbacks()
        }
    }
}

#Preview {
    AdminFeedbackView()
}
