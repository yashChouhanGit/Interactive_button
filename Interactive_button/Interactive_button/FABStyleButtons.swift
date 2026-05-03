import SwiftUI

struct FABSolidButton: View {
    var body: some View {
        Button {} label: {
            Image(systemName: "plus")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(Circle().fill(Color(red: 0.40, green: 0.35, blue: 0.88)))
                .shadow(color: .purple.opacity(0.5), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
    }
}

struct FABDashedButton: View {
    var body: some View {
        Button {} label: {
            ZStack {
                Circle()
                    .strokeBorder(Color.red, style: StrokeStyle(lineWidth: 2.5, dash: [5, 4]))
                    .frame(width: 48, height: 48)
                Image(systemName: "smallcircle.filled.circle")
                    .font(.system(size: 18))
                    .foregroundStyle(.red)
            }
        }
        .buttonStyle(.plain)
    }
}

struct FABGradientButton: View {
    var body: some View {
        Button {} label: {
            Image(systemName: "bolt.fill")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(
                    Circle().fill(
                        RadialGradient(colors: [.orange, .red],
                                       center: .topLeading,
                                       startRadius: 4,
                                       endRadius: 44)
                    )
                )
        }
        .buttonStyle(.plain)
    }
}

struct FABGlowButton: View {
    var body: some View {
        Button {} label: {
            Image(systemName: "moon.fill")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(Circle().fill(Color.cyan))
                .shadow(color: .cyan.opacity(0.8), radius: 10)
                .shadow(color: .cyan.opacity(0.4), radius: 20)
        }
        .buttonStyle(.plain)
    }
}
