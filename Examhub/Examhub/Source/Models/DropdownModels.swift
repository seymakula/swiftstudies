// Source/Models/DropdownModels.swift
import Foundation

struct School: Codable, Identifiable {
    let id: String // Backend'den ID String olarak geliyor olabilir
    let name: String
}

struct Department: Codable, Identifiable {
    let id: String
    let name: String
}

struct Course: Codable, Identifiable {
    let id: String
    let name: String
}
