// Source/Services/UserExamService.swift
import Foundation

class UserExamService {
    static let shared = UserExamService()
    
    // Backend Adresi (Localhost)
    // Eğer gerçek cihazda deneyeceksen buraya bilgisayarının IP adresini yazmalısın.
    private let baseURL = "http://192.168.1.38:3000/api"
    
    private init() {}
    
    // MARK: - 1. GERÇEK API İSTEKLERİ (Dropdown Verileri)
    // Backend'deki publicRoutes.js dosyasına bağlanır.
    
    // Okulları (Fakülteleri) Getir
    func getSchools() async -> [School] {
        guard let url = URL(string: "\(baseURL)/schools") else { return [] }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let schools = try JSONDecoder().decode([School].self, from: data)
            return schools
        } catch {
            print("⚠️ Okullar çekilemedi (Backend kapalı olabilir): \(error)")
            // Backend kapalıysa test için manuel veri dönelim:
            return [School(id: "1", name: "Mühendislik"), School(id: "2", name: "Tıp")]
        }
    }
    
    // Bölümleri Getir
    func getDepartments(schoolId: String) async -> [Department] {
        guard let url = URL(string: "\(baseURL)/schools/\(schoolId)/departments") else { return [] }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let departments = try JSONDecoder().decode([Department].self, from: data)
            return departments
        } catch {
            print("⚠️ Bölümler çekilemedi: \(error)")
            return [Department(id: "1", name: "Bilgisayar Müh."), Department(id: "2", name: "Endüstri Müh.")]
        }
    }
    
    // Dersleri Getir
    func getCourses(departmentId: String) async -> [Course] {
        guard let url = URL(string: "\(baseURL)/departments/\(departmentId)/courses") else { return [] }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let courses = try JSONDecoder().decode([Course].self, from: data)
            return courses
        } catch {
            print("⚠️ Dersler çekilemedi: \(error)")
            return [Course(id: "1", name: "Veri Tabanı"), Course(id: "2", name: "Algoritma")]
        }
    }
    
    // MARK: - 2. MOCK DATA (Backend'de Henüz Hazır Olmayanlar)
    // Bu kısımlar uygulamanın çökmemesi için sahte veri üretir.
    
    // Arama Fonksiyonu (UserHomeView)
    func searchExams(faculty: String, department: String, course: String, type: String) async throws -> [Exam] {
        
        return [
            Exam(id: UUID(), courseName: course.isEmpty ? "Örnek Ders" : course, examType: type.isEmpty ? "Vize" : type, duration: 60),
            Exam(id: UUID(), courseName: "İleri \(course)", examType: "Final", duration: 90)
        ]
    }
   

        // Bir dersin dosyalarını/sınavlarını getir
        func getExamsForCourse(courseName: String) async -> [Exam] {
            
            
            // ARTIK DOSYA İSİMLERİ DÖNÜYORUZ:
            // 'examType' alanını Dosya Adı, 'duration' alanını Dosya Boyutu (KB/MB) gibi düşünelim.
            
            if courseName.contains("Veri Tabanı") {
                return [
                    Exam(id: UUID(), courseName: courseName, examType: "2023_Vize_Sorulari.pdf", duration: 2), // 2 MB
                    Exam(id: UUID(), courseName: courseName, examType: "Hafta_1_Ders_Notlari.pdf", duration: 5),
                    Exam(id: UUID(), courseName: courseName, examType: "SQL_Odev_Cozumleri.pdf", duration: 1)
                ]
            } else if courseName.contains("Nesne") {
                return [
                    Exam(id: UUID(), courseName: courseName, examType: "OOP_Giris_Sunumu.pdf", duration: 3),
                    Exam(id: UUID(), courseName: courseName, examType: "Final_Calisma_Sorulari.pdf", duration: 4)
                ]
            } else {
                return [
                    Exam(id: UUID(), courseName: courseName, examType: "Genel_Ders_Notlari.pdf", duration: 2)
                ]
            }
        }
    
    // Favorileri Getir (FavoritesView)
    func getFavorites() async -> [FavoriteItem] {
        try? await Task.sleep(nanoseconds: 500_000_000)
        return [
            FavoriteItem(title: "Veri Tabanı Yönetimi", examType: "Vize", topic: "Sql temelleri", isFavorite: true),
            FavoriteItem(title: "Mobil Programlama", examType: "Final", topic: "SwiftUI", isFavorite: true),
            FavoriteItem(title: "Siber Güvenlik", examType: "Vize", topic: "Firewall", isFavorite: true),
            FavoriteItem(title: "Yapay Zeka", examType: "Proje", topic: "Makine Öğrenmesi", isFavorite: true)
        ]
    }
    
    // Kategoriye göre dersleri getir (CategoryExamsView)
    func getExamsByCategory(category: String) async -> [String] {
        try? await Task.sleep(nanoseconds: 500_000_000)
        return ["Veri Tabanı Yönetimi", "Veri Yapıları", "Nesne Yönelimli Programlama", "C Dilinde Programlama"]
    }
    
    // Filtreler için string listesi (Eski yapı uyumluluğu için)
    func getFaculties() async -> [String] { return ["Mühendislik", "Tıp", "Hukuk"] }
    func getCourses() async -> [String] { return ["Veri Tabanı", "Algoritma"] }
}
