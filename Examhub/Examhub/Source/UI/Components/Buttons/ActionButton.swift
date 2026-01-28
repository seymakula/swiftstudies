import SwiftUI
// MARK: - Action Button
struct ActionButton: View {
    let title: String
    let icon: String?
    let style: ActionButtonStyle
    let action: () -> Void
    
    enum ActionButtonStyle {
        case primary
        case secondary
        case outline
        
        var backgroundColor: Color {
            switch self {
            case .primary: return Color(Color.appButton)
            case .secondary: return Color(Color.appButton)
            case .outline: return .clear
            }
        }
        
        var textColor: Color {
            switch self {
            case .primary: return .white
            case .secondary: return .primary
            case .outline: return .blue
            }
        }
        
        var borderColor: Color {
            switch self {
            case .outline: return .blue
            default: return .clear
            }
        }
    }
    
    var body: some View {
        Button(action: action) {
            HStack {
                if let icon = icon {
                    Image(systemName: icon)
                }
                Text(title)
                    .fontWeight(.medium)
            }
            .foregroundColor(style.textColor)
            .padding()
            .frame(maxWidth: .infinity)
            .background(style.backgroundColor)
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(style.borderColor, lineWidth: style == .outline ? 1 : 0)
            )
        }
    }
}
