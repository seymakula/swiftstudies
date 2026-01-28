// Source/Models/FavoriteItem.swift
import Foundation

struct FavoriteItem: Identifiable {
    let id = UUID()
    let title: String
    let examType: String
    let topic: String
    var isFavorite: Bool
    // DİKKAT: color özelliği buradaydıysa SİL. Çünkü backend'den renk gelmez.
}
