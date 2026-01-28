import SwiftUI
// MARK: - Logo Card
struct LogoCard: View {
    let title: String
    let subtitle: String?
    let variant: LogoVariant
    
    enum LogoVariant {
        case standard
        case compact
        case large
    }
    
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text("A+")
                    .font(.title)
                    .fontWeight(.bold)
                
                if variant == .compact {
                    VStack(alignment: .leading) {
                        Text("EXAM")
                            .font(.caption)
                            .fontWeight(.semibold)
                        Text("HUB")
                            .font(.caption)
                            .fontWeight(.semibold)
                    }
                }
            }
            
            if variant != .compact {
                VStack {
                    Text("EXAM")
                        .font(.headline)
                        .fontWeight(.semibold)
                    Text("HUB")
                        .font(.headline)
                        .fontWeight(.semibold)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 2)
    }
}

