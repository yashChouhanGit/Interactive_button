import SwiftUI

struct RaisedTabFABView: View {
    @State private var selectedTab  = 0
    @State private var fabExpanded  = false

    private let navyBg = Color(red: 0.15, green: 0.21, blue: 0.33)

    private let subIcons  = ["camera.fill", "photo.fill", "mic.fill"]
    private let subRadius: CGFloat = 120

    var body: some View {
        ZStack {
            navyBg.ignoresSafeArea()

            tabContent
                .transition(.opacity)
                .id(selectedTab)
                .animation(.easeInOut(duration: 0.2), value: selectedTab)

            // Dim overlay — tapping it collapses the fan
            if fabExpanded {
                Color.black.opacity(0.35)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                            fabExpanded = false
                        }
                    }
                    .transition(.opacity)
            }

            // Sub-button fan layer, pinned just above the tab bar
            GeometryReader { geo in
                let fabCenterX = geo.size.width / 2
                // FAB center is at bottom of content area minus the "above-bar" offset
                let fabCenterY = geo.size.height - RaisedTabBar.fabAboveBar / 2

                ZStack {
                    ForEach(0..<subIcons.count, id: \.self) { idx in
                        let angle = subButtonAngle(idx: idx, total: subIcons.count)
                        let rad   = angle * .pi / 180
                        let dx    = subRadius * cos(rad)
                        let dy    = -subRadius * sin(rad)

                        SubFABButton(icon: subIcons[idx], color: RaisedTabBar.fabColor)
                            .position(x: fabCenterX + (fabExpanded ? dx : 0),
                                      y: fabCenterY + (fabExpanded ? dy : 0))
                            .scaleEffect(fabExpanded ? 1 : 0.01)
                            .opacity(fabExpanded ? 1 : 0)
                            .animation(
                                .spring(response: 0.5, dampingFraction: 0.42)
                                .delay(fabExpanded
                                       ? Double(idx) * 0.08
                                       : Double(subIcons.count - 1 - idx) * 0.05),
                                value: fabExpanded
                            )
                    }
                }
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            RaisedTabBar(selectedTab: $selectedTab, fabExpanded: $fabExpanded)
                .background(
                    VStack(spacing: 0) {
                        Color.clear
                            .frame(height: RaisedTabBar.fabAboveBar)
                        RaisedTabBar.barBg
                            .ignoresSafeArea(edges: .bottom)
                    }
                )
        }
        .navigationTitle(tabTitle)
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(navyBg, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        #endif
    }

    // MARK: - Tab content

    @ViewBuilder
    private var tabContent: some View {
        switch selectedTab {
        case 0: FavouritesTabView()
        case 1: MessagesTabView()
        case 2: BrowseTabView()
        case 3: TagsTabView()
        default: EmptyView()
        }
    }

    private var tabTitle: String {
        ["Favourites", "Messages", "Browse", "Tags"][safe: selectedTab] ?? ""
    }

    // Spread 3 buttons evenly across the upper semicircle (45°–135°)
    private func subButtonAngle(idx: Int, total: Int) -> Double {
        let start = 45.0
        let end   = 135.0
        guard total > 1 else { return (start + end) / 2 }
        return start + Double(idx) * (end - start) / Double(total - 1)
    }
}

// MARK: - Sub-button

private struct SubFABButton: View {
    let icon:  String
    let color: Color

    var body: some View {
        Button {} label: {
            ZStack {
                Circle()
                    .fill(color)
                    .frame(width: 50, height: 50)
                    .shadow(color: color.opacity(0.45), radius: 8, y: 3)
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(.white)
            }
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Helpers

private extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}

// MARK: - Preview

#Preview {
    NavigationStack { RaisedTabFABView() }
}
