// Source/Services/AuthService.swift
import Foundation

// MARK: - API Yanıt Modelleri
struct AuthResponse: Codable {
    let message: String?
    let token: String?
    let userId: String?
}

enum APIError: Error {
    case invalidURL
    case requestFailed
    case decodingError
    case serverMessage(String)
}

class AuthService {
    static let shared = AuthService()
    
    // ✅ Backend Adresi
    private let baseURL = "http://127.0.0.1:3000/api"
    
    private init() {}
    
    // MARK: - 1. KAYIT OL (Register)
    func register(fullName: String, email: String, pass: String) async throws -> Bool {
        print("🔵 REGISTER İSTEĞİ BAŞLIYOR...")
        guard let url = URL(string: "\(baseURL)/users") else { throw APIError.invalidURL }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: Any] = [
            "username": fullName,
            "email": email,
            "password": pass,
            "role": "user"
        ]
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else { throw APIError.requestFailed }
        
        print("🟢 Register Yanıtı: \(httpResponse.statusCode)")
        
        if (200...299).contains(httpResponse.statusCode) {
            return true
        } else {
            if let responseString = String(data: data, encoding: .utf8) {
                print("Hata Detayı: \(responseString)")
            }
            throw APIError.serverMessage("Kayıt başarısız: \(httpResponse.statusCode)")
        }
    }
    
    // MARK: - 2. GİRİŞ YAP (Login)
    func login(username: String, pass: String) async throws -> Bool {
        print("🔵 LOGIN İSTEĞİ BAŞLIYOR...")
        guard let url = URL(string: "\(baseURL)/login") else { throw APIError.invalidURL }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: Any] = ["username": username, "password": pass]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else { throw APIError.requestFailed }
        
        print("🟢 Login Yanıtı: \(httpResponse.statusCode)")
        
        if httpResponse.statusCode == 200 {
            if let decodedResponse = try? JSONDecoder().decode(AuthResponse.self, from: data),
               let token = decodedResponse.token {
                UserDefaults.standard.set(token, forKey: "authToken")
                return true
            }
            return true
        } else {
            throw APIError.serverMessage("Kullanıcı adı veya şifre hatalı.")
        }
    }
    
    // MARK: - 3. PROFİL BİLGİLERİNİ GETİR
    func getUserProfile() async throws -> User {
        try await Task.sleep(nanoseconds: 500_000_000)
        let currentName = SessionManager.shared.currentUserName ?? "Kullanıcı"
        
        return User(
            id: "1",
            username: currentName,
            email: "kulaseyma19@gmail.com",
            role: "Öğrenci",
            isPremium: true,
            joinDate: Date()
        )
    }
    
    // MARK: - 4. OTP DOĞRULAMA (Simülasyon)
    func verifyOTP(email: String, code: String) async throws -> Bool {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        return code == "1234"
    }
    
    // MARK: - 5. ŞİFRE SIFIRLAMA (Simülasyon)
    func resetPassword(email: String) async throws -> Bool {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        print("📧 Şifre sıfırlama: \(email)")
        return true
    }
    
    // MARK: - 6. PROFİL GÜNCELLEME (GÜNCELLENDİ: Mevcut Şifre Kontrolü)
    func updateProfile(username: String, currentPassword: String?, newPassword: String?) async throws -> Bool {
        
        // Simüle edilmiş bekleme
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        // Kural: Eğer yeni şifre varsa, mevcut şifre de olmak zorundadır.
        if newPassword != nil && (currentPassword == nil || currentPassword!.isEmpty) {
            throw APIError.serverMessage("Şifre değiştirmek için lütfen mevcut şifrenizi girin.")
        }
        
        // (Burada normalde Backend'e PUT isteği atılır)
        print("✅ Profil başarıyla güncellendi: \(username)")
        return true
    }
    
    // MARK: - 7. HESAP SİLME (Simülasyon)
    func deleteAccount() async throws {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        print("✅ Hesap silindi")
    }
    
    // MARK: - 8. ÇIKIŞ YAP
    func logout() {
        UserDefaults.standard.removeObject(forKey: "authToken")
        print("🚪 Çıkış yapıldı.")
    }
}
