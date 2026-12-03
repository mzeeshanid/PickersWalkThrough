import SwiftUI

/// Shared chrome for every demo: a Form with a short explanation on top.
struct DemoScreen<Content: View>: View {
    let demo: DemoCase
    @ViewBuilder var content: Content

    var body: some View {
        Form {
            Section {
            } footer: {
                Text(demo.summary)
                    .font(.subheadline)
            }
            content
        }
        .navigationTitle(demo.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// A rounded preview tile used to show the result of a picker.
struct ResultBadge: View {
    let text: String
    var systemImage: String? = nil
    var tint: Color = .accentColor

    var body: some View {
        HStack(spacing: 8) {
            if let systemImage {
                Image(systemName: systemImage)
            }
            Text(text)
        }
        .font(.headline)
        .foregroundStyle(tint)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(tint.opacity(0.12), in: .rect(cornerRadius: 12))
    }
}
