// ExamData.swift
import Foundation

// MARK: - Veri Modelleri (Statik Veri Destekli)

struct Fakulte: Codable, Identifiable {
    let id: Int
    let ad: String
    
    // UI/Preview ve Mock Data için Statik Örnek
    static let mockFakulteler: [Fakulte] = [
        Fakulte(id: 1, ad: "Mühendislik"),
        Fakulte(id: 2, ad: "Fen-Edebiyat"),
        Fakulte(id: 3, ad: "Mimarlık")
    ]
}

struct Bolum: Codable, Identifiable {
    let id: Int
    let fakulteID: Int // Hangi fakülteye ait olduğunu tutar (Filtreleme için kritik)
    let ad: String
    
    // UI/Preview ve Mock Data için Statik Örnek
    static let mockBolumler: [Bolum] = [
        Bolum(id: 101, fakulteID: 1, ad: "Bilgisayar Mühendisliği"),
        Bolum(id: 102, fakulteID: 1, ad: "Yazılım Mühendisliği"),
        Bolum(id: 201, fakulteID: 2, ad: "Matematik"),
        Bolum(id: 202, fakulteID: 2, ad: "Fizik"),
        Bolum(id: 301, fakulteID: 3, ad: "Peyzaj Mimarlığı")
    ]
}
// ... Ders modeli için de benzer mock veri oluşturulabilir.
