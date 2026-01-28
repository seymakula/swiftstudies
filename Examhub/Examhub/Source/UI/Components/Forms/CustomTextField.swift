// Components/Forms/CustomTextField.swift

import SwiftUI

struct CustomTextField: View {
    let placeholder: String
    @Binding var text: String
    let showEyeIcon: Bool
    @State private var isSecure: Bool
    
    init(placeholder: String, text: Binding<String>, isSecure: Bool = false, showEyeIcon: Bool = false) {
        self.placeholder = placeholder
        self._text = text
        self.showEyeIcon = showEyeIcon
        self._isSecure = State(initialValue: isSecure)
    }
    
    var body: some View {
        HStack {
            Image(systemName: "person")
                .foregroundColor(.gray)
                .frame(width: 20)
            
            Group {
                if isSecure && showEyeIcon {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                }
            }
            
            if showEyeIcon {
                Button {
                    isSecure.toggle()
                } label: {
                    Image(systemName: isSecure ? "eye.slash" : "eye")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color(.systemGray4), lineWidth: 1)
        )
    }
}
