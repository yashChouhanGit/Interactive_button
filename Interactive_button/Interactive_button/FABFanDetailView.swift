import SwiftUI

struct FABFanDetailView: View {

    @State private var isExpanded    = false
    @State private var showCustomize = false
    @State private var fabColorIdx   = 0
    @State private var subColorIdx   = 0
    @State private var buttonCount   = 7
    @State private var radius: CGFloat = 110
    @State private var subStyle      = FanSubStyle.mixed
    @State private var animSpeed     = FanAnimSpeed.normal

    static let fabPresets: [Color] = [
        Color(red: 0.40, green: 0.35, blue: 0.88), .blue, .green, .orange, .pink,
    ]
    static let subPresets: [Color] = [.red, .orange, .yellow, .teal, .cyan]

    private var fabColor: Color { Self.fabPresets[fabColorIdx] }
    private var subColor: Color { Self.subPresets[subColorIdx] }

    private let allIcons = [
        "circle.bottomhalf.filled", "smallcircle.filled.circle", "record.circle",
        "circle.lefthalf.filled",   "record.circle",             "smallcircle.filled.circle",
        "circle.bottomhalf.filled", "target",                    "circle.righthalf.filled",
    ]

    private var subItems: [(icon: String, dashed: Bool)] {
        (0..<buttonCount).map { i in
            let dashed: Bool
            switch subStyle {
            case .solid:  dashed = false
            case .dashed: dashed = true
            case .mixed:  dashed = i % 3 == 1
            }
            return (icon: allIcons[i % allIcons.count], dashed: dashed)
        }
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            // Title
            VStack {
                Text("Floating Action Button\nAnimation/Interaction")
                    .font(.title).fontWeight(.bold)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .padding(.top, 16).padding(.horizontal, 24)
                Spacer()
            }

            // Gear button top-right
            VStack {
                HStack {
                    Spacer()
                    Button { showCustomize = true } label: {
                        Image(systemName: "slider.horizontal.3")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundStyle(.white)
                            .padding(10)
                            .background(Circle().fill(Color.white.opacity(0.15)))
                    }
                    .buttonStyle(.plain)
                    .padding(.top, 8).padding(.trailing, 16)
                }
                Spacer()
            }

            // Fan + main FAB
            VStack {
                Spacer()
                ZStack {
                    ForEach(Array(subItems.enumerated()), id: \.offset) { idx, item in
                        FanSubButton(icon: item.icon, dashed: item.dashed, color: subColor)
                            .offset(arcOffset(idx, total: subItems.count))
                            .scaleEffect(isExpanded ? 1 : 0.3)
                            .opacity(isExpanded ? 1 : 0)
                            .animation(
                                .spring(response: animSpeed.response, dampingFraction: 0.66)
                                .delay(
                                    isExpanded
                                    ? Double(idx) * 0.055
                                    : Double(subItems.count - 1 - idx) * 0.035
                                ),
                                value: isExpanded
                            )
                    }

                    Button {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                            isExpanded.toggle()
                        }
                    } label: {
                        ZStack {
                            Circle()
                                .fill(fabColor)
                                .frame(width: 66, height: 66)
                                .shadow(color: fabColor.opacity(0.55), radius: 12, y: 5)
                            Image(systemName: "xmark")
                                .font(.system(size: 22, weight: .semibold))
                                .foregroundStyle(.white)
                                .rotationEffect(.degrees(isExpanded ? 0 : 135))
                                .animation(.spring(response: 0.35, dampingFraction: 0.6), value: isExpanded)
                        }
                    }
                    .buttonStyle(.plain)
                }
                .padding(.bottom, 64)
            }
        }
        .sheet(isPresented: $showCustomize) {
            FABCustomizeSheet(
                fabColorIdx: $fabColorIdx,
                subColorIdx: $subColorIdx,
                buttonCount: $buttonCount,
                radius:      $radius,
                subStyle:    $subStyle,
                animSpeed:   $animSpeed
            )
        }
        .navigationTitle("FAB Fan")
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        #endif
    }

    private func arcOffset(_ idx: Int, total: Int) -> CGSize {
        let deg = 180.0 - Double(idx) * (180.0 / Double(max(total - 1, 1)))
        let rad = deg * .pi / 180
        return CGSize(width: radius * cos(rad), height: -radius * sin(rad))
    }
}

#Preview {
    NavigationStack { FABFanDetailView() }
}
