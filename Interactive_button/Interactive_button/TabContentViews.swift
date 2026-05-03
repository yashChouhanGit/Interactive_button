import SwiftUI

// MARK: - Shared tab placeholder

private struct TabPlaceholder: View {
    let icon: String
    let title: String
    let accent: Color

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: icon)
                .font(.system(size: 72, weight: .thin))
                .foregroundStyle(accent.opacity(0.35))
            Text(title)
                .font(.title2).fontWeight(.semibold)
                .foregroundStyle(.white.opacity(0.5))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Tab screens

struct FavouritesTabView: View {
    var body: some View {
        TabPlaceholder(icon: "heart.fill", title: "Favourites", accent: .pink)
    }
}

struct MessagesTabView: View {
    var body: some View {
        TabPlaceholder(icon: "bubble.left.fill", title: "Messages", accent: .blue)
    }
}

struct BrowseTabView: View {
    var body: some View {
        TabPlaceholder(icon: "line.horizontal.3", title: "Browse", accent: .green)
    }
}

struct TagsTabView: View {
    var body: some View {
        TabPlaceholder(icon: "tag.fill", title: "Tags", accent: .orange)
    }
}

// MARK: - FAB create sheet

struct FABCreateSheet: View {
    @Environment(\.dismiss) private var dismiss

    private let actions: [(label: String, icon: String, color: Color)] = [
        ("New Post",      "square.and.pencil", .blue),
        ("New Story",     "camera.fill",       .purple),
        ("Upload Photo",  "photo.fill",        .green),
        ("Record Video",  "video.fill",        .red),
    ]

    var body: some View {
        NavigationStack {
            List(actions, id: \.label) { action in
                Button {
                    dismiss()
                } label: {
                    Label(action.label, systemImage: action.icon)
                        .foregroundStyle(action.color)
                        .font(.body.weight(.medium))
                }
            }
            .navigationTitle("Create New")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium])
    }
}
