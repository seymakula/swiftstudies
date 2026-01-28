// Source/Services/SessionManager.swift
import Foundation
import Observation

@Observable
class SessionManager {
    // Tüm uygulama genelinde tek bir yönetici (Singleton)
    static let shared = SessionManager()
    
    // Kullanıcı giriş yaptı mı?
    var isLoggedIn: Bool = false
    
    // Giriş yapan kullanıcı bilgisi
    var currentUserName: String? = nil
    
    // ✅ YENİ: Profil Fotoğrafı Verisi (UserDefaults ile kalıcı yapıyoruz)
    var currentUserImageData: Data? {
        didSet {
            // Veri her değiştiğinde hafızaya kaydet
            UserDefaults.standard.set(currentUserImageData, forKey: "savedProfileImage")
        }
    }
    
    private init() {
        // Uygulama ilk açıldığında hafızada kayıtlı fotoğraf var mı kontrol et
        if let savedData = UserDefaults.standard.data(forKey: "savedProfileImage") {
            self.currentUserImageData = savedData
        }
    }
    
    // Giriş Yapma İşlemi
    func login(username: String) {
        self.isLoggedIn = true
        self.currentUserName = username
    }
    
    // Çıkış Yapma İşlemi
    func logout() {
        self.isLoggedIn = false
        self.currentUserName = nil
        
        // İstersen çıkış yapınca fotoğrafı da silebilirsin (Opsiyonel)
        // self.currentUserImageData = nil
        // UserDefaults.standard.removeObject(forKey: "savedProfileImage")
    }
}
