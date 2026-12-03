import SwiftUI

// MARK: - 1. Basic picker (.automatic)

struct AutomaticPickerDemo: View {
    @State private var flavor: Flavor = .chocolate

    var body: some View {
        DemoScreen(demo: .automatic) {
            Section("In a Form") {
                Picker("Flavor", selection: $flavor) {
                    ForEach(Flavor.allCases) { flavor in
                        Text(flavor.title).tag(flavor)
                    }
                }
            }

            Section("On its own") {
                HStack {
                    Text("Scoops of")
                    Picker("Flavor", selection: $flavor) {
                        ForEach(Flavor.allCases) { flavor in
                            Text(flavor.title).tag(flavor)
                        }
                    }
                    .labelsHidden()
                    .fixedSize()
                }
            }

            Section {
                ResultBadge(text: flavor.title, systemImage: flavor.symbol)
            }
        }
    }
}

// MARK: - 2. Enum options & labels

struct EnumPickerDemo: View {
    @State private var flavor: Flavor? = nil

    var body: some View {
        DemoScreen(demo: .enumLabels) {
            Section {
                Picker("Topping", systemImage: "sparkles", selection: $flavor) {
                    Text("None").tag(Flavor?.none)
                    ForEach(Flavor.allCases) { flavor in
                        Label(flavor.title, systemImage: flavor.symbol)
                            .tag(Optional(flavor))
                    }
                }
            }

            Section {
                ResultBadge(text: flavor?.title ?? "No topping",
                            systemImage: flavor?.symbol ?? "circle.dashed")
            }
        }
    }
}
