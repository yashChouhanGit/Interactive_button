import SwiftUI

struct GradientButton: View {
    var body: some View {
        Button("Tap") {}
            .padding(.horizontal, 18).padding(.vertical, 9)
            .background(
                Capsule().fill(LinearGradient(
                    colors: [.purple, .blue],
                    startPoint: .leading, endPoint: .trailing))
            )
            .foregroundStyle(.white)
            .font(.subheadline.weight(.semibold))
            .buttonStyle(.plain)
    }
}

struct CapsuleFillButton: View {
    var body: some View {
        Button("Tap") {}
            .padding(.horizontal, 18).padding(.vertical, 9)
            .background(Capsule().fill(Color.indigo))
            .foregroundStyle(.white)
            .font(.subheadline.weight(.semibold))
            .buttonStyle(.plain)
    }
}

struct CapsuleOutlineButton: View {
    var body: some View {
        Button("Tap") {}
            .padding(.horizontal, 18).padding(.vertical, 9)
            .background(Capsule().strokeBorder(Color.indigo, lineWidth: 2))
            .foregroundStyle(.indigo)
            .font(.subheadline.weight(.semibold))
            .buttonStyle(.plain)
    }
}

struct ShadowedButton: View {
    var body: some View {
        Button("Tap") {}
            .padding(.horizontal, 18).padding(.vertical, 9)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(.white)
                    .shadow(color: .black.opacity(0.18), radius: 6, y: 4)
            )
            .foregroundStyle(.blue)
            .font(.subheadline.weight(.semibold))
            .buttonStyle(.plain)
    }
}
