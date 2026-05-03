import SwiftUI

struct IconCircleButton: View {
    let icon: String
    let color: Color

    var body: some View {
        Button {} label: {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 42, height: 42)
                .background(Circle().fill(color))
        }
        .buttonStyle(.plain)
    }
}

struct IconSquareButton: View {
    let icon: String
    let color: Color

    var body: some View {
        Button {} label: {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 42, height: 42)
                .background(RoundedRectangle(cornerRadius: 10).fill(color))
        }
        .buttonStyle(.plain)
    }
}
