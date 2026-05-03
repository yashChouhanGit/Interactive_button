import SwiftUI

struct FABCustomizeSheet: View {
    @Binding var fabColorIdx: Int
    @Binding var subColorIdx: Int
    @Binding var buttonCount: Int
    @Binding var radius: CGFloat
    @Binding var subStyle: FanSubStyle
    @Binding var animSpeed: FanAnimSpeed

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("FAB Button Color") {
                    colorRow(presets: FABFanDetailView.fabPresets, selected: $fabColorIdx)
                }

                Section("Sub-button Color") {
                    colorRow(presets: FABFanDetailView.subPresets, selected: $subColorIdx)
                }

                Section("Button Count") {
                    Stepper("\(buttonCount) buttons", value: $buttonCount, in: 3...9)
                }

                Section("Arc Radius  —  \(Int(radius)) pt") {
                    Slider(value: $radius, in: 80...160, step: 5)
                }

                Section("Sub-button Style") {
                    Picker("Style", selection: $subStyle) {
                        ForEach(FanSubStyle.allCases, id: \.self) {
                            Text($0.rawValue).tag($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Animation Speed") {
                    Picker("Speed", selection: $animSpeed) {
                        ForEach(FanAnimSpeed.allCases, id: \.self) {
                            Text($0.rawValue).tag($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            }
            .navigationTitle("Customize FAB")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    @ViewBuilder
    private func colorRow(presets: [Color], selected: Binding<Int>) -> some View {
        HStack(spacing: 14) {
            ForEach(presets.indices, id: \.self) { i in
                Circle()
                    .fill(presets[i])
                    .frame(width: 36, height: 36)
                    .overlay(Circle().stroke(.white, lineWidth: selected.wrappedValue == i ? 3 : 0))
                    .shadow(color: presets[i].opacity(0.5), radius: selected.wrappedValue == i ? 6 : 0)
                    .onTapGesture { withAnimation { selected.wrappedValue = i } }
            }
        }
        .padding(.vertical, 6)
    }
}
