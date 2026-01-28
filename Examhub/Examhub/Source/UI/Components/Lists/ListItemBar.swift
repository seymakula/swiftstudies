import SwiftUI
// MARK: - List Item
struct ListItemButton: View {
    let title: String
    let subtitle: String?
    let trailingIcon: String?
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.body)
                        .foregroundColor(Color.primary)
                    
                    if let subtitle = subtitle {
                        Text(subtitle)
                            .font(.caption)
                            .foregroundColor(Color.secondary)
                    }
                }
                
                Spacer()
                
                if let trailingIcon = trailingIcon {
                    Image(systemName: trailingIcon)
                        .foregroundColor(Color.gray)
                }
            }
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(8)
        }
    }
}

