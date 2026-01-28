// Source/ViewModels/Admin/AdminUsersViewModel.swift
import Foundation
import Observation

@Observable
class UsersViewModel {
    var users: [User] = []
    var searchText: String = ""
    var isLoading = false
    
    // Arama Filtresi
    var filteredUsers: [User] {
        if searchText.isEmpty {
            return users
        } else {
            return users.filter {
                $0.username.localizedCaseInsensitiveContains(searchText) ||
                $0.email.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    // Verileri Çek
    func fetchUsers() {
        isLoading = true
        Task {
            do {
                let data = try await UserService.shared.fetchUsers()
                await MainActor.run {
                    self.users = data
                    self.isLoading = false
                }
            } catch {
                print("Kullanıcılar çekilemedi: \(error)")
                self.isLoading = false
            }
        }
    }
    
    // Kullanıcı Sil
    func deleteUser(id: String) {
        // UI'dan hemen kaldır
        if let index = users.firstIndex(where: { $0.id == id }) {
            users.remove(at: index)
        }
        
        Task {
            try? await UserService.shared.deleteUser(id: id)
        }
    }
}

