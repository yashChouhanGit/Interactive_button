import SwiftUI

struct RaisedTabBar: View {
    @Binding var selectedTab: Int
    @Binding var fabExpanded: Bool

    // ── Pixel-matched to the reference ──────────────────────────────
    static let barBg    = Color(red: 0.09, green: 0.14, blue: 0.22)
    static let fabColor = Color(red: 0.0,  green: 0.74, blue: 1.0)
    static let dimColor = Color(red: 0.37, green: 0.49, blue: 0.64)

    // Bar height (visible dark strip)
    static let barHeight: CGFloat = 56
    // FAB diameter — larger than the bar so it pops above
    static let fabSize: CGFloat   = 72
    // Total component height: FAB_radius + 8pt clearance above bar + bar
    static let fabAboveBar: CGFloat = fabSize / 2 + 8          // 44
    static let containerHeight: CGFloat = barHeight + fabAboveBar // 100

    private let tabs: [(icon: String, filled: String)] = [
        ("heart",             "heart.fill"),
        ("bubble.right",      "bubble.right.fill"),
        ("line.horizontal.3", "line.horizontal.3"),
        ("tag",               "tag.fill"),
    ]

    var body: some View {
        // ── NO offset used anywhere — avoids SwiftUI hit-test mismatch ──
        ZStack {
            // 1. Bar background + icons (anchored to bottom of container)
            VStack(spacing: 0) {
                Spacer(minLength: 0)
                iconRow
                    .frame(height: Self.barHeight)
                    .background(barBackground)
            }

            // 2. FAB anchored to TOP of container so its layout == visual frame
            VStack(spacing: 0) {
                fabButton
                Spacer(minLength: 0)
            }
        }
        .frame(height: Self.containerHeight)
    }

    // MARK: - Sub-views

    private var iconRow: some View {
        HStack(spacing: 0) {
            tabIcon(0)
            tabIcon(1)
            Color.clear.frame(maxWidth: .infinity)   // gap under FAB
            tabIcon(2)
            tabIcon(3)
        }
    }

    private var barBackground: some View {
        Self.barBg
            .overlay(alignment: .top) {
                Rectangle()
                    .fill(Color.white.opacity(0.10))
                    .frame(height: 0.5)
            }
    }

    private var fabButton: some View {
        Button {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                fabExpanded.toggle()
            }
        } label: {
            ZStack {
                Circle()
                    .fill(Self.fabColor)
                    .frame(width: Self.fabSize, height: Self.fabSize)
                    .shadow(color: Self.fabColor.opacity(0.30),
                            radius: 10, x: 0, y: 4)

                Image(systemName: "plus")
                    .font(.system(size: 28, weight: .medium))
                    .foregroundStyle(.white)
                    .rotationEffect(.degrees(fabExpanded ? 45 : 0))
                    .animation(.spring(response: 0.35, dampingFraction: 0.6), value: fabExpanded)
            }
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity)
    }

    @ViewBuilder
    private func tabIcon(_ index: Int) -> some View {
        let tab    = tabs[index]
        let active = selectedTab == index
        Button {
            withAnimation(.easeInOut(duration: 0.18)) { selectedTab = index }
        } label: {
            Image(systemName: active ? tab.filled : tab.icon)
                .font(.system(size: 22, weight: .light))
                .foregroundStyle(active ? .white : Self.dimColor)
                .frame(maxWidth: .infinity, minHeight: Self.barHeight)
        }
        .buttonStyle(.plain)
    }
}
