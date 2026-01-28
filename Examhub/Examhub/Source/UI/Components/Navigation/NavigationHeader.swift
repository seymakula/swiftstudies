// Components/Navigation/NavigationHeader.swift

import SwiftUI

struct NavigationHeader: View {
    let title: String
    let showBackButton: Bool
    let onBackTap: () -> Void
    
    var body: some View {
        HStack {
            if showBackButton {
                Button(action: onBackTap) {
                    Image(systemName: "arrow.left")
                        .font(.title2)
                        .foregroundColor(.primary)
                }
            }
            
            Spacer()
            
            Text(title)
                .font(.title2)
                .foregroundColor(.primary)
            
            Spacer()
            
            if showBackButton {
                Image(systemName: "arrow.left")
                    .font(.title2)
                    .opacity(0)
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
    }
}
