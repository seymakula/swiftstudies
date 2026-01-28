import Foundation
import Observation

@Observable
class FavoritesViewModel {
    // UI'ın dinlediği veri listesi
    var favorites: [FavoriteItem] = []
    
    // Yükleniyor göstergesi için durum
    var isLoading = false
    
    // 1. Favorileri Servisten Çek
    func fetchFavorites() {
        isLoading = true
        
        Task {
            // UserExamService içindeki getFavorites fonksiyonunu çağırıyoruz
            let data = await UserExamService.shared.getFavorites()
            
            // UI güncellemeleri her zaman ana iş parçacığında (Main Actor) yapılmalı
            await MainActor.run {
                self.favorites = data
                self.isLoading = false
            }
        }
    }
    
    // 2. Favoriden Çıkarma İşlemi
    func toggleFavorite(id: UUID) {
        // Listeden ilgili öğeyi bul
        if let index = favorites.firstIndex(where: { $0.id == id }) {
            // Animasyonlu silinmesi için listeden kaldırıyoruz
            favorites.remove(at: index)
            
            // NOT: Gerçek bir uygulamada burada Backend'e de istek atılır.
            // Örn: await UserExamService.shared.removeFavorite(id: id)
        }
    }
}
