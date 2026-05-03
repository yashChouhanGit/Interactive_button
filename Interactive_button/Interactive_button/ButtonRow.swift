import SwiftUI

struct ButtonRow<B: View>: View {
    let label: String
    let subtitle: String
    @ViewBuilder let button: () -> B

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(label)
                    .font(.subheadline).fontWeight(.medium)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            button()
        }
        .padding(.vertical, 4)
    }
}
