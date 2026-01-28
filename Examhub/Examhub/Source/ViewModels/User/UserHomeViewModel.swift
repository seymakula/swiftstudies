// Source/ViewModels/User/UserHomeViewModel.swift
import Foundation
import Observation

@Observable
class UserHomeViewModel {
    // MARK: - Seçimler (UI'daki String değerler)
    var selectedFaculty = ""
    var selectedDepartment = ""
    var selectedCourse = ""
    var selectedExamType = ""
    
    // MARK: - UI Listeleri (Dropdown'da görünecek İsimler)
    var faculties: [String] = []   // Okul İsimleri
    var departments: [String] = [] // Bölüm İsimleri
    var courses: [String] = []     // Ders İsimleri
    let examTypes = ["Vize", "Final", "Büt"]
    
    // MARK: - Arka Plan Verileri (ID'leri tutmak için)
    // UI sadece isimleri bilir, ama biz ID'leri burada saklarız
    private var schoolsData: [School] = []
    private var departmentsData: [Department] = []
    private var coursesData: [Course] = []
    
    // Sonuçlar ve Durum
    var foundExams: [Exam] = []
    var isLoading = false
    var showResults = false
    
    // MARK: - 1. Sayfa Açılınca Okulları Yükle
    func loadFilterOptions() {
        isLoading = true
        Task {
            // Servisten School objelerini çekiyoruz
            let schools = await UserExamService.shared.getSchools()
            
            await MainActor.run {
                self.schoolsData = schools // Objeleri sakla (ID lazım olacak)
                self.faculties = schools.map { $0.name } // Sadece isimleri UI'a ver
                self.isLoading = false
                
                // Varsayılan seçimi ayarla (Opsiyonel)
                if let first = schools.first {
                    // self.selectedFaculty = first.name // İstersen otomatik seçtir
                }
            }
        }
    }
    
    // MARK: - 2. Fakülte Değişince Bölümleri Getir
    func updateDepartments() {
        // Seçilen fakülte isminden, o fakültenin ID'sini bulalım
        guard let selectedSchoolObj = schoolsData.first(where: { $0.name == selectedFaculty }) else {
            return
        }
        
        // Alt seçimleri sıfırla
        selectedDepartment = ""
        selectedCourse = ""
        departments = []
        courses = []
        
        isLoading = true
        Task {
            // ID'ye göre bölümleri çek (Burada hata alıyordun, artık schoolId kullanıyoruz)
            let deps = await UserExamService.shared.getDepartments(schoolId: selectedSchoolObj.id)
            
            await MainActor.run {
                self.departmentsData = deps
                self.departments = deps.map { $0.name } // İsimleri UI'a ver
                self.isLoading = false
            }
        }
    }
    
    // MARK: - 3. Bölüm Değişince Dersleri Getir
    // (Bunu View'da .onChange içine eklemen gerekecek)
    func updateCourses() {
        guard let selectedDepObj = departmentsData.first(where: { $0.name == selectedDepartment }) else {
            return
        }
        
        selectedCourse = ""
        courses = []
        
        isLoading = true
        Task {
            let crs = await UserExamService.shared.getCourses(departmentId: selectedDepObj.id)
            
            await MainActor.run {
                self.coursesData = crs
                self.courses = crs.map { $0.name }
                self.isLoading = false
            }
        }
    }
    
    // MARK: - "Getir" Aksiyonu
    func searchExams() {
        isLoading = true
        
        Task {
            do {
                let results = try await UserExamService.shared.searchExams(
                    faculty: selectedFaculty,
                    department: selectedDepartment,
                    course: selectedCourse,
                    type: selectedExamType
                )
                
                await MainActor.run {
                    self.foundExams = results
                    self.isLoading = false
                    self.showResults = true
                }
            } catch {
                await MainActor.run { self.isLoading = false }
            }
        }
    }
}
