import SwiftUI

struct FanSubButton: View {
    let icon: String
    let dashed: Bool
    let color: Color

    var body: some View {
        ZStack {
            if dashed {
                Circle()
                    .strokeBorder(color, style: StrokeStyle(lineWidth: 2.5, dash: [5, 4]))
                    .frame(width: 48, height: 48)
                Image(systemName: icon)
                    .font(.system(size: 17))
                    .foregroundStyle(color)
            } else {
                Circle()
                    .fill(color)
                    .frame(width: 48, height: 48)
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.white)
            }
        }
    }
}
