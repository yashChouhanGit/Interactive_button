import SwiftUI

struct LoadingButton: View {
    @State private var loading = false

    var body: some View {
        Button {
            loading = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { loading = false }
        } label: {
            Group {
                if loading {
                    ProgressView().tint(.white)
                } else {
                    Text("Load")
                }
            }
            .frame(width: 56)
        }
        .buttonStyle(.borderedProminent)
        .tint(.indigo)
        .disabled(loading)
    }
}

struct ToggleButton: View {
    @State private var on = false

    var body: some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) { on.toggle() }
        } label: {
            Label(on ? "Saved" : "Save", systemImage: on ? "bookmark.fill" : "bookmark")
                .font(.subheadline.weight(.semibold))
        }
        .buttonStyle(.borderedProminent)
        .tint(on ? .green : .blue)
        .animation(.easeInOut(duration: 0.2), value: on)
    }
}

struct ScaleStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.88 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

struct ScalePressButton: View {
    var body: some View {
        Button("Press Me") {}
            .padding(.horizontal, 18).padding(.vertical, 9)
            .background(Capsule().fill(Color.teal))
            .foregroundStyle(.white)
            .font(.subheadline.weight(.semibold))
            .buttonStyle(ScaleStyle())
    }
}

struct BounceButton: View {
    @State private var bouncing = false

    var body: some View {
        Button {
            withAnimation(.interpolatingSpring(stiffness: 400, damping: 8)) { bouncing = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { bouncing = false }
        } label: {
            Image(systemName: "hand.tap.fill")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(Circle().fill(Color.pink))
                .scaleEffect(bouncing ? 1.35 : 1)
        }
        .buttonStyle(.plain)
    }
}
