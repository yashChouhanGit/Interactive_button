import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {

                // MARK: System Styles
                Section("System Styles") {
                    ButtonRow(label: "Bordered Prominent", subtitle: ".borderedProminent") {
                        Button("Tap") {}.buttonStyle(.borderedProminent)
                    }
                    ButtonRow(label: "Bordered", subtitle: ".bordered") {
                        Button("Tap") {}.buttonStyle(.bordered)
                    }
                    ButtonRow(label: "Borderless", subtitle: ".borderless") {
                        Button("Tap") {}.buttonStyle(.borderless)
                    }
                    ButtonRow(label: "Plain", subtitle: ".plain") {
                        Button("Tap") {}.buttonStyle(.plain)
                    }
                }

                // MARK: Color & Tint
                Section("Color & Tint") {
                    ButtonRow(label: "Destructive", subtitle: ".tint(.red)") {
                        Button("Delete") {}.buttonStyle(.borderedProminent).tint(.red)
                    }
                    ButtonRow(label: "Orange", subtitle: ".tint(.orange)") {
                        Button("Action") {}.buttonStyle(.borderedProminent).tint(.orange)
                    }
                    ButtonRow(label: "Gradient Fill", subtitle: "LinearGradient") {
                        GradientButton()
                    }
                }

                // MARK: Shape
                Section("Shape") {
                    ButtonRow(label: "Capsule Fill", subtitle: "Custom capsule") {
                        CapsuleFillButton()
                    }
                    ButtonRow(label: "Capsule Outline", subtitle: "Stroke border") {
                        CapsuleOutlineButton()
                    }
                    ButtonRow(label: "Rounded Card", subtitle: "Shadow + fill") {
                        ShadowedButton()
                    }
                    ButtonRow(label: "Pill", subtitle: ".controlSize(.large)") {
                        Button("Continue") {}
                            .buttonStyle(.borderedProminent)
                            .controlSize(.large)
                    }
                }

                // MARK: Icon
                Section("Icon") {
                    ButtonRow(label: "Label + Icon", subtitle: "Label(title:image:)") {
                        Button { } label: { Label("Like", systemImage: "heart.fill") }
                            .buttonStyle(.borderedProminent).tint(.pink)
                    }
                    ButtonRow(label: "Icon Only — Circle", subtitle: "SF Symbol + Circle") {
                        IconCircleButton(icon: "star.fill", color: .yellow)
                    }
                    ButtonRow(label: "Icon Only — Square", subtitle: "RoundedRectangle") {
                        IconSquareButton(icon: "square.and.arrow.up", color: .blue)
                    }
                }

                // MARK: FAB Style
                Section("FAB Style") {
                    ButtonRow(label: "FAB — Solid", subtitle: "Circle fill") {
                        FABSolidButton()
                    }
                    ButtonRow(label: "FAB — Dashed", subtitle: "Dashed stroke") {
                        FABDashedButton()
                    }
                    ButtonRow(label: "FAB — Gradient", subtitle: "Radial gradient") {
                        FABGradientButton()
                    }
                    ButtonRow(label: "FAB — Glow", subtitle: "Shadow glow") {
                        FABGlowButton()
                    }
                    NavigationLink(destination: FABFanDetailView()) {
                        HStack {
                            VStack(alignment: .leading, spacing: 3) {
                                Text("FAB Fan Animation")
                                    .font(.subheadline).fontWeight(.medium)
                                Text("Semicircle spread · customizable")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            ZStack {
                                Circle()
                                    .fill(Color(red: 0.40, green: 0.35, blue: 0.88))
                                    .frame(width: 38, height: 38)
                                Image(systemName: "xmark")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(.white)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }

                // MARK: Tab Bar FAB
                Section("Tab Bar FAB") {
                    NavigationLink(destination: RaisedTabFABView()) {
                        HStack {
                            VStack(alignment: .leading, spacing: 3) {
                                Text("Raised Tab FAB")
                                    .font(.subheadline).fontWeight(.medium)
                                Text("Tab bar with elevated center button")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            ZStack {
                                Circle()
                                    .fill(Color(red: 0.08, green: 0.73, blue: 0.96))
                                    .frame(width: 38, height: 38)
                                Image(systemName: "plus")
                                    .font(.system(size: 15, weight: .bold))
                                    .foregroundStyle(.white)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }

                // MARK: Interactive
                Section("Interactive") {
                    ButtonRow(label: "Loading", subtitle: "ProgressView on tap") {
                        LoadingButton()
                    }
                    ButtonRow(label: "Toggle", subtitle: "Stateful fill") {
                        ToggleButton()
                    }
                    ButtonRow(label: "Scale Press", subtitle: "Custom ButtonStyle") {
                        ScalePressButton()
                    }
                    ButtonRow(label: "Bounce", subtitle: "Spring on tap") {
                        BounceButton()
                    }
                }
            }
            .navigationTitle("Button Styles")
        }
    }
}

#Preview {
    ContentView()
}
