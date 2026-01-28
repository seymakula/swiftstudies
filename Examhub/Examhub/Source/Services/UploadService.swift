//
//  UploadService.swift
//  Examhub
//
//  Created by ŞEYMA on 24.11.2025.
//


// Source/Services/UploadService.swift
import Foundation

class UploadService {
    static let shared = UploadService()
    private init() {}
    
    // Dosya yükleme simülasyonu (Progress döndürür)
    func uploadFiles(files: [String]) async throws {
        for i in 1...10 {
            try await Task.sleep(nanoseconds: 200_000_000) // 0.2 sn bekle
            // Burada normalde progress callback çağrılır ama basit tutmak için sadece bekliyoruz
            print("Yükleniyor... %\(i * 10)")
        }
        print("Dosyalar yüklendi: \(files)")
    }
}