//
//  CustomDropdownView.swift
//  Examhub
//
//  Created by ŞEYMA on 20.10.2025.
//


import SwiftUI

// MARK: - Yeniden Kullanılabilir Dropdown Bileşeni

/// Figma tasarımındaki özel stille (yuvarlak köşeli, gri, gölgeli)
/// hazırlanmış bir seçim menüsü (Dropdown) bileşenidir.
// Hata Çözümü: Kullanılmayan 'Selection: Hashable' generic parametresi kaldırıldı.
struct CustomDropdownView<Content: View>: View {
    
    // MARK: - Gerekli Parametreler
    
    /// Dropdown'ın üstündeki küçük gri başlık (örn: "Fakülte seçin").
    let baslik: String
    
    /// Şu an seçili olan öğenin metni (örn: "Mühendislik").
    /// Bu, butonun içinde görünen metindir.
    @Binding var seciliAd: String
    
    /// Dropdown'ın pasif olup olmadığını belirler.
    /// (örn: Fakülte seçilmeden Bölüm pasif olmalı).
    var isDisabled: Bool = false
    
    /// Dropdown Menu içeriğini sağlayan closure.
    /// Genellikle ForEach ile Button listesi içerir.
    @ViewBuilder let menuContent: () -> Content

    // MARK: - Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            
            // 1. Dropdown Üst Başlığı (Fakülte seçin)
            Text(baslik)
                .font(.subheadline)
                .foregroundColor(.gray)
                .padding(.horizontal)
                // Başlığı, dropdown'ın biraz üstüne taşımak için
                .offset(y: 10)

            // 2. Dropdown Menü Alanı
            Menu {
                // Menü içeriği buraya gelecek (Button listesi)
                menuContent()
            } label: {
                // Menu'nün Görsel Etiketi (Figma Tasarımı)
                DropdownLabel(
                    metin: seciliAd,
                    isActive: !isDisabled
                )
            }
            // Pasif olduğunda devre dışı bırak
            .disabled(isDisabled)
            .padding(.horizontal)
        }
    }
}

// MARK: - Dropdown'ın Görsel Etiketi (Tek Başına Kullanılabilir)

/// Dropdown'ın Figma stilindeki gri, yuvarlak köşeli buton etiketini oluşturur.
struct DropdownLabel: View {
    
    let metin: String
    var isActive: Bool = true // Pasif durumda gri tonlamayı sağlamak için

    var body: some View {
        HStack {
            Text(metin)
                .font(.body)
                .fontWeight(.regular)
                // Pasif ise daha gri, aktif ise normal renk
                .foregroundColor(isActive ? .primary : .gray.opacity(0.8))
            
            Spacer()
            
            Image(systemName: "chevron.down")
                .foregroundColor(.gray)
        }
        // Figma'daki butonu taklit eden stil
        .frame(height: 50)
        .padding(.horizontal, 20)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color(white: 0.95)) // Açık gri dolgu
                .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 5) // Hafif gölge
        )
    }
}

// MARK: - Önizleme (Preview)

// Bu kodu ContentView veya başka bir View içinde nasıl kullanacağınızı gösterir.
struct CustomDropdownView_Preview: View {
    
    // State'ler, seçili metni tutmak için gereklidir.
    @State private var fakulteSecimi = "Mühendislik"
    @State private var bolumSecimi = "Bilgisayar Mühendisliği"
    @State private var dersSecimi = "Nesne Yönelimli Programlama"
    
    // Örnek veri
    let fakulteler = ["Mühendislik", "Fen-Edebiyat", "Mimarlık"]
    let bilgisayarBolumleri = ["Bilgisayar Mühendisliği", "Yazılım Mühendisliği"]

    var body: some View {
        VStack(spacing: 30) {
            Text("Dropdown Komponent Örneği")
                .font(.title2)
            
            // 1. Fakülte Dropdown'ı (Aktif)
            CustomDropdownView(
                baslik: "Fakülte seçin",
                seciliAd: $fakulteSecimi,
                isDisabled: false
            ) {
                ForEach(fakulteler, id: \.self) { fakulte in
                    Button(fakulte) {
                        fakulteSecimi = fakulte
                        // Seçim yapıldığında diğer seçimleri sıfırla
                        bolumSecimi = "Bölüm seçin"
                    }
                }
            }
            
            // 2. Bölüm Dropdown'ı (Fakülte seçilmeden pasif olabilir)
            CustomDropdownView(
                baslik: "Bölüm seçin",
                seciliAd: $bolumSecimi,
                // Örnek Pasiflik Durumu:
                isDisabled: fakulteSecimi == "Mühendislik" ? false : true // Sadece Mühendislik seçiliyse aktif
            ) {
                ForEach(bilgisayarBolumleri, id: \.self) { bolum in
                    Button(bolum) {
                        bolumSecimi = bolum
                    }
                }
            }
            
            // 3. Ders Dropdown'ı (Pasif Görünüm)
            CustomDropdownView(
                baslik: "Ders seçin",
                seciliAd: $dersSecimi,
                isDisabled: true // Örnek için bilerek pasif yapıldı
            ) {
                // Menü içeriği görünmez olsa da zorunlu olarak eklenmeli
                Text("Seçimler önce yapılmalı")
            }
            
            Spacer()
        }
        .padding(.top, 50)
    }
}
