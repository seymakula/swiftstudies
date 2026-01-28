import SwiftUI
// MARK: - Search Bar
struct SearchBar: View {
    @Binding var searchText: String
    let placeholder: String
    let showFilter: Bool
    let onFilterTap: () -> Void
    
    var body: some View {
        HStack {
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                
                TextField(placeholder, text: $searchText)
            }
            .padding(.horizontal)
            .padding(.vertical, 12)
            .background(Color(.systemGray6))
            .cornerRadius(25)
            
            if showFilter {
                Button(action: onFilterTap) {
                    Image(systemName: "line.3.horizontal.decrease")
                        .foregroundColor(.gray)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                }
            }
        }
    }
}

