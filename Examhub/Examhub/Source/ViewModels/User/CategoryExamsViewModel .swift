//
//  CategoryExamsViewModel 2.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/ViewModels/User/CategoryExamsViewModel.swift
import Foundation
import Observation

@Observable
class CategoryExamsViewModel {
    var categoryName: String
    var subjects: [String] = []
    
    // Favorileri tutmak için basit bir Set kullanıyoruz (Ders ismine göre)
    var favoriteSubjects: Set<String> = []
    
    var isLoading = false
    
    init(categoryName: String) {
        self.categoryName = categoryName
    }
    
    // Verileri Çek
    func fetchSubjects() {
        isLoading = true
        Task {
            let data = await UserExamService.shared.getExamsByCategory(category: categoryName)
            await MainActor.run {
                self.subjects = data
                // Varsayılan olarak hepsini favori yapmıştın, şimdilik boş bırakıyorum veya
                // self.favoriteSubjects = Set(data) // Hepsi favori olsun dersen bunu aç
                self.isLoading = false
            }
        }
    }
    
    // Favori Ekle/Çıkar
    func toggleFavorite(subject: String) {
        if favoriteSubjects.contains(subject) {
            favoriteSubjects.remove(subject)
        } else {
            favoriteSubjects.insert(subject)
        }
    }
    
    // Favori mi?
    func isFavorite(_ subject: String) -> Bool {
        return favoriteSubjects.contains(subject)
    }
}
