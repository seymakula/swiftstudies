// Components/Buttons/IconButton.swift

import SwiftUI

struct IconButton: View {
    let iconName: String
    let size: CGFloat
    let action: () -> Void
    
    init(iconName: String, size: CGFloat = 24, action: @escaping () -> Void = {}) {
        self.iconName = iconName
        self.size = size
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            Image(systemName: iconName)
                .font(.system(size: size, weight: .medium))
                .foregroundColor(.primary)
                .frame(width: 44, height: 44)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Figma Icons to SF Symbols Mapping
extension IconButton {
    
    // İlk sıra iconları
    static func lockButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "lock", action: action)
    }
    
    static func personButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "person", action: action)
    }
    
    static func downloadButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "arrow.down", action: action)
    }
    
    static func eyeButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "eye", action: action)
    }
    
    static func atButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "at", action: action)
    }
    
    static func searchButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "magnifyingglass", action: action)
    }
    
    static func homeButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "house", action: action)
    }
    
    static func heartButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "heart", action: action)
    }
    
    static func playButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "play.fill", action: action)
    }
    
    static func backButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "arrow.left", action: action)
    }
    
    static func starFilledButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "star.fill", action: action)
    }
    
    // İkinci sıra iconları
    static func starButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "star", action: action)
    }
    
    static func editButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "pencil", action: action)
    }
    
    static func documentButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "doc", action: action)
    }
    
    static func forwardButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "arrow.right", action: action)
    }
    
    static func shareButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "square.and.arrow.up", action: action)
    }
    
    static func copyButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "doc.on.doc", action: action)
    }
    
    static func gridButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "grid", action: action)
    }
    
    static func grid3x3Button(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "grid.circle", action: action)
    }
    
    static func linkButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "link", action: action)
    }
    
    static func peopleButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "person.2", action: action)
    }
    
    static func addButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "plus", action: action)
    }
    
    static func deleteButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "trash", action: action)
    }
    
    static func filterButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "line.3.horizontal.decrease", action: action)
    }
    
    static func binButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "trash.circle", action: action)
    }
    
    static func eyeSlashButton(action: @escaping () -> Void = {}) -> some View {
        IconButton(iconName: "eye.slash", action: action)
    }
}

// MARK: - Preview
struct IconButton_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            HStack {
                IconButton.lockButton()
                IconButton.personButton()
                IconButton.searchButton()
                IconButton.homeButton()
                IconButton.heartButton()
            }
            
            HStack {
                IconButton.starButton()
                IconButton.editButton()
                IconButton.addButton()
                IconButton.deleteButton()
                IconButton.filterButton()
            }
        }
        .padding()
    }
}
