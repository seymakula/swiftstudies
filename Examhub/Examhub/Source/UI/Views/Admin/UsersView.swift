// Source/UI/Views/Admin/UsersView.swift
import SwiftUI

struct UsersView: View {
    @State private var viewModel = UsersViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 16) {
            
            // MARK: - Header
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "arrow.left")
                        .foregroundColor(Color("AppPrimaryTextColor"))
                }
                Spacer()
                Text("Kullanıcılar")
                    .font(.custom("Poppins-SemiBold", size: 20))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                Spacer()
                Image(systemName: "arrow.left").opacity(0)
            }
            .padding(.horizontal)
            .padding(.top, 10)
            
            // MARK: - Search Bar
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                TextField("İsim veya e-posta ara", text: $viewModel.searchText)
                    .autocorrectionDisabled()
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(20)
            .padding(.horizontal)
            
            // MARK: - Liste
            if viewModel.isLoading {
                Spacer()
                ProgressView()
                Spacer()
            } else if viewModel.filteredUsers.isEmpty {
                Spacer()
                Text("Kullanıcı bulunamadı.")
                    .foregroundColor(.gray)
                Spacer()
            } else {
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(viewModel.filteredUsers) { user in
                            HStack {
                                // Kullanıcı Avatarı (Sembolik)
                                Circle()
                                    .fill(Color.gray.opacity(0.2))
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        Text(user.username.prefix(1))
                                            .font(.custom("Poppins-SemiBold", size: 16))
                                            .foregroundColor(Color("AppPrimaryTextColor"))
                                    )
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(user.username)
                                        .font(.custom("Poppins-SemiBold", size: 16))
                                        .foregroundColor(Color("AppPrimaryTextColor"))
                                    
                                    Text(user.role) // Öğrenci / Öğretmen
                                        .font(.caption)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 2)
                                        .background(user.role == "Öğretmen" ? Color.orange.opacity(0.2) : Color.blue.opacity(0.1))
                                        .cornerRadius(4)
                                        .foregroundColor(Color("AppPrimaryTextColor"))
                                }
                                
                                Spacer()
                                
                                // Premium Rozeti
                                if user.isPremium {
                                    Image(systemName: "crown.fill")
                                        .foregroundColor(.yellow)
                                        .font(.caption)
                                }
                                
                                // Sil Butonu
                                Button(action: {
                                    withAnimation {
                                        viewModel.deleteUser(id: user.id)
                                    }
                                }) {
                                    Image(systemName: "trash")
                                        .foregroundColor(.red.opacity(0.8))
                                        .padding(.leading, 10)
                                }
                            }
                            .padding()
                            .background(Color("AppButtonColor")) // veya Color.white
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color("AppSecondryColor"), lineWidth: 1) // veya Color.gray
                            )
                            .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                }
            }
        }
        .navigationBarHidden(true)
        .background(Color("AppBackgroundColor").ignoresSafeArea()) // veya Color.white
        // Sayfa açılınca verileri çek
        .task {
            viewModel.fetchUsers()
        }
    }
}

#Preview {
    UsersView()
}
