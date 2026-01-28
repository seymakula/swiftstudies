// Source/ViewModels/User/UploadQuestionViewModel.swift
import Foundation
import Observation

@Observable
class UploadQuestionViewModel {
    // Yüklenen dosyaların isimlerini tutan liste
    var uploadedFiles: [String] = ["Dersnotlari.pdf", "soru.png"]
    
    var uploadProgress: Double = 0.0
    var isUploading = false
    var isCompleted = false
    var errorMessage: String?
    
    // ✅ YENİ: Gerçek dosya seçildiğinde çalışacak fonksiyon
    // View tarafındaki .fileImporter'dan gelen URL'i alır
    func addSelectedFile(url: URL) {
        // Dosya ismini URL'den çekiyoruz (Örn: "file:///.../Odev.pdf" -> "Odev.pdf")
        let fileName = url.lastPathComponent
        
        // Listeye ekle (Aynı dosya varsa eklememek için basit bir kontrol)
        if !uploadedFiles.contains(fileName) {
            uploadedFiles.append(fileName)
            print("Dosya listeye eklendi: \(fileName)")
        } else {
            print("Bu dosya zaten listede mevcut.")
        }
        
        // NOT: Gerçek bir uygulamada, dosyayı sunucuya yüklemek için
        // bu URL'den dosya verisini (Data) okuyup bir değişkende tutman gerekir.
        // Şimdilik sadece simülasyon yaptığımız için ismini almak yeterli.
    }
    
    // Dosya Silme
    func removeFile(name: String) {
        if let index = uploadedFiles.firstIndex(of: name) {
            uploadedFiles.remove(at: index)
        }
    }
    
    // Gönderme İşlemi
    func sendFiles() {
        guard !uploadedFiles.isEmpty else {
            errorMessage = "Lütfen en az bir dosya ekleyin."
            return
        }
        
        isUploading = true
        uploadProgress = 0.0
        errorMessage = nil
        
        Task {
            // Yükleme çubuğu animasyonu (Simülasyon)
            for _ in 1...10 {
                try? await Task.sleep(nanoseconds: 300_000_000)
                await MainActor.run {
                    if self.uploadProgress < 1.0 {
                        self.uploadProgress += 0.1
                    }
                }
            }
            
            // Servis Çağrısı
            try? await UploadService.shared.uploadFiles(files: uploadedFiles)
            
            await MainActor.run {
                self.isUploading = false
                self.isCompleted = true
                self.uploadedFiles.removeAll() // Yükleme bitince listeyi temizle
                self.uploadProgress = 0.0
            }
        }
    }
}
