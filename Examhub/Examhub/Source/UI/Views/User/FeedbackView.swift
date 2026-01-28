// Source/UI/Views/User/FeedbackView.swift
import SwiftUI

struct FeedbackView: View {
    @State private var vm = FeedbackViewModel()
    @Environment(\.dismiss) var dismiss
    
    // TabBar için state (Geri bildirim sayfası genellikle Profil sekmesinden açılır, o yüzden 2 seçtim)
    @State private var selectedTab = 2
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                // MARK: - Başlık kısmı
                HStack {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "arrow.left")
                            .font(.system(size: 20, weight: .medium))
                            .foregroundColor(Color("AppPrimaryTextColor"))
                    }
                    
                    Spacer()
                    
                    Text("Geri Bildirim Gönder")
                        .font(.custom("Poppins-Medium", size: 20))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                    
                    Spacer()
                    
                    Image(systemName: "arrow.left").opacity(0)
                }
                .padding(.horizontal)
                .padding(.top, 10)
                
                // MARK: - Açıklama
                Text("Geri bildirimleriniz bizim için çok değerli. Lütfen aşağıdaki formu doldurarak düşüncelerinizi bizimle paylaşın.")
                    .font(.custom("Poppins-Regular", size: 16))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                    .multilineTextAlignment(.leading)
                    .padding(.horizontal)
                
                // MARK: - Konu seçimi
                VStack(alignment: .leading, spacing: 8) {
                    Text("Konu")
                        .font(.custom("Poppins-Medium", size: 16)) // Font biraz küçültüldü
                        .foregroundColor(Color("AppPrimaryTextColor"))
                    
                    Menu {
                        ForEach(vm.topics, id: \.self) { topic in
                            Button(topic) {
                                vm.selectedTopic = topic
                            }
                        }
                    } label: {
                        HStack {
                            Text(vm.selectedTopic.isEmpty ? "Konu seçin" : vm.selectedTopic)
                                .foregroundColor(vm.selectedTopic.isEmpty ? Color.gray.opacity(0.6) : Color("AppPrimaryTextColor"))
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color("AppSecondSearchbarColor")) // Assets kontrolü
                        .cornerRadius(30)
                        .shadow(color: .gray.opacity(0.15), radius: 3, x: 0, y: 2)
                    }
                }
                .padding(.horizontal)
                
                // MARK: - Geri bildirim kutusu
                VStack(alignment: .leading, spacing: 8) {
                    Text("Geri bildiriminiz")
                        .font(.custom("Poppins-Medium", size: 16))
                        .foregroundColor(Color("AppPrimaryTextColor"))
                    
                    ZStack(alignment: .topLeading) {
                        RoundedRectangle(cornerRadius: 30)
                            .fill(Color("AppSecondSearchbarColor"))
                            .shadow(color: .gray.opacity(0.15), radius: 3, x: 0, y: 2)
                        
                        if vm.feedbackText.isEmpty {
                            Text("Geri bildirimi buraya yazın.")
                                .foregroundColor(Color("AppPrimaryTextColor").opacity(0.5))
                                .padding(.horizontal, 20)
                                .padding(.vertical, 16)
                        }
                        
                        TextEditor(text: $vm.feedbackText)
                            .padding(12)
                            .scrollContentBackground(.hidden)
                            .background(Color.clear)
                            .frame(height: 160)
                    }
                    .frame(height: 160) // Yükseklik sabitlendi
                }
                .padding(.horizontal)
                
                // Hata Mesajı
                if let error = vm.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.caption)
                }
                
                // MARK: - Gönder butonu
                Button(action: {
                    // Klavyeyi kapat
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                    vm.sendFeedback()
                }) {
                    ZStack {
                        if vm.isLoading {
                            ProgressView()
                        } else {
                            Text("Gönder")
                                .font(.custom("Poppins-Medium", size: 16))
                        }
                    }
                    .foregroundColor(Color("AppPrimaryTextColor"))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color("AppSecondryColor")) // Assets kontrolü
                    .cornerRadius(30)
                    .shadow(color: .gray.opacity(0.3), radius: 4, x: 0, y: 2)
                }
                .disabled(vm.isLoading)
                .padding(.horizontal)
                .padding(.top, 10)
                
                Spacer()
                
                // MARK: - Alt navigasyon (CustomTabBar)
                CustomTabBar(selectedTab: $selectedTab)
            }
            .background(Color("AppBackgroundColor").ignoresSafeArea())
            .navigationBarHidden(true)
            // Başarılı gönderim uyarısı
            .alert("Teşekkürler", isPresented: $vm.isSent) {
                Button("Tamam", role: .cancel) { }
            } message: {
                Text("Geri bildiriminiz başarıyla iletildi.")
            }
        }
    }
}

#Preview {
    FeedbackView()
}
