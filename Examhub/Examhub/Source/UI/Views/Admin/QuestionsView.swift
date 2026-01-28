//
//  ExamsView.swift
//  Examhub
//
//  Created by ŞEYMA on 31.10.2025.
//


import SwiftUI

struct QuestionsView: View {
    var body: some View {
        VStack(spacing: 16) {
            
            // MARK: - Üst Başlık
            HStack {
                Image(systemName: "arrow.left")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                
                Spacer()
                
                Text("Sorular")
                    .font(.custom("Poppins-SemiBold", size: 20))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                
                Spacer()
                
                // Sağ tarafta boşluk bırakmak için görünmez ikon
                Image(systemName: "arrow.left")
                    .opacity(0)
            }
            .padding(.horizontal)
            .padding(.top, 12)
            
            // MARK: - Arama Çubuğu
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(Color("AppPrimaryTextColor").opacity(0.7))
                    
                    TextField("Soru ara", text: .constant(""))
                        .font(.custom("Poppins-Medium", size: 14))
                }
                .padding(.vertical, 10)
                .padding(.horizontal)
                .background(Color.gray.opacity(0.15))
                .cornerRadius(20)
                .overlay(
                    HStack {
                        Spacer()
                        Image(systemName: "line.3.horizontal.decrease.circle")
                            .foregroundColor(Color("AppPrimaryTextColor").opacity(0.7))
                            .padding(.trailing, 14)
                    }
                )
            }
            .padding(.horizontal)
            .padding(.top, 4)
            
            // MARK: - Sınav Kartları Listesi
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(0..<6) { _ in
                        QuestionCard(question: "Soru 1",answer: "Çözümü göster")
                    }
                }
                .padding(.horizontal)
                .padding(.top, 4)
            }
            
            // MARK: - Yeni Sınav Ekle Butonu
            HStack {
                Text("Yeni soru ekle")
                    .font(.custom("Poppins-Regular", size: 16))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                
                Spacer()
                
                Image(systemName: "plus")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(Color("AppPrimaryTextColor"))
            }
            .padding()
            .background(Color.gray.opacity(0.15))
            .cornerRadius(18)
            .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .background(Color.white.ignoresSafeArea())
    }
}

// MARK: - ExamCard Bileşeni
struct QuestionCard: View {
    var question: String
    var answer: String
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(question)
                    .font(.custom("Poppins-SemiBold", size: 16))
                    .foregroundColor(Color("AppPrimaryTextColor"))
                Text(answer)
                    .font(.custom("Poppins-Medium", size: 13))
                    .foregroundColor(Color("AppPrimaryTextColor").opacity(0.8))
            }
            
            Spacer()
            
            Image(systemName: "trash")
                .font(.system(size: 18))
                .foregroundColor(Color("AppPrimaryTextColor"))
            Image(systemName: "pencil")
                .font(.system(size: 18))
                .foregroundColor(Color("AppPrimaryTextColor"))
        }
        
        .padding()
        .background(Color("AppButtonColor"))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color("AppSecondryColor"), lineWidth: 2)
        )
        .cornerRadius(12)
        
    }
    
}

