import SwiftUI

struct ButtonStyleRow: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let view: AnyView
}

struct ContentView: View {

    @State private var isLoading = false

    var buttonStyles: [ButtonStyleRow] {
        [
            ButtonStyleRow(
                title: "Filled",
                subtitle: ".borderedProminent",
                view: AnyView(
                    Button("Tap Me") {}
                        .buttonStyle(.borderedProminent)
                )
            ),
            ButtonStyleRow(
                title: "Bordered",
                subtitle: ".bordered",
                view: AnyView(
                    Button("Tap Me") {}
                        .buttonStyle(.bordered)
                )
            ),
            ButtonStyleRow(
                title: "Borderless",
                subtitle: ".borderless",
                view: AnyView(
                    Button("Tap Me") {}
                        .buttonStyle(.borderless)
                )
            ),
            ButtonStyleRow(
                title: "Plain",
                subtitle: ".plain",
                view: AnyView(
                    Button("Tap Me") {}
                        .buttonStyle(.plain)
                        .foregroundStyle(.primary)
                )
            ),
            ButtonStyleRow(
                title: "Destructive",
                subtitle: "tint(.red)",
                view: AnyView(
                    Button("Delete") {}
                        .buttonStyle(.borderedProminent)
                        .tint(.red)
                )
            ),
            ButtonStyleRow(
                title: "Capsule",
                subtitle: "Custom shape",
                view: AnyView(
                    Button("Tap Me") {}
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(Capsule().fill(Color.blue))
                        .foregroundStyle(.white)
                )
            ),
            ButtonStyleRow(
                title: "Outlined",
                subtitle: "Custom stroke",
                view: AnyView(
                    Button("Tap Me") {}
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(
                            Capsule().stroke(Color.blue, lineWidth: 2)
                        )
                        .foregroundStyle(.blue)
                )
            ),
            ButtonStyleRow(
                title: "Icon Button",
                subtitle: "Label with icon",
                view: AnyView(
                    Button {
                    } label: {
                        Label("Favourite", systemImage: "heart.fill")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.pink)
                )
            ),
            ButtonStyleRow(
                title: "Icon Only",
                subtitle: "SF Symbol circle",
                view: AnyView(
                    Button {
                    } label: {
                        Image(systemName: "star.fill")
                            .font(.title2)
                            .padding(12)
                            .background(Circle().fill(Color.yellow))
                            .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                )
            ),
            ButtonStyleRow(
                title: "Loading",
                subtitle: "Async action state",
                view: AnyView(
                    LoadingButton()
                )
            ),
            ButtonStyleRow(
                title: "Gradient",
                subtitle: "LinearGradient fill",
                view: AnyView(
                    Button("Tap Me") {}
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(
                            Capsule().fill(
                                LinearGradient(
                                    colors: [.purple, .blue],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        )
                        .foregroundStyle(.white)
                )
            ),
            ButtonStyleRow(
                title: "Shadowed",
                subtitle: "Custom shadow",
                view: AnyView(
                    Button("Tap Me") {}
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.white)
                                .shadow(color: .black.opacity(0.2), radius: 6, x: 0, y: 4)
                        )
                        .foregroundStyle(.blue)
                )
            ),
        ]
    }

    var body: some View {
        NavigationStack {
            List(buttonStyles) { row in
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(row.title)
                            .font(.headline)
                        Text(row.subtitle)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    row.view
                }
                .padding(.vertical, 6)
            }
            .navigationTitle("Button Styles")
        }
    }
}

struct LoadingButton: View {
    @State private var loading = false

    var body: some View {
        Button {
            loading = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                loading = false
            }
        } label: {
            if loading {
                ProgressView()
                    .tint(.white)
                    .frame(width: 60)
            } else {
                Text("Load")
                    .frame(width: 60)
            }
        }
        .buttonStyle(.borderedProminent)
        .tint(.indigo)
        .disabled(loading)
    }
}

#Preview {
    ContentView()
}
