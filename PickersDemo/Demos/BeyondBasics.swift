import SwiftUI

// MARK: - 9. Picker in a toolbar menu

struct ToolbarMenuPickerDemo: View {
    @State private var field: SortField = .date
    @State private var direction: SortDirection = .descending

    private let files: [(name: String, date: Int, size: Int, kind: String)] = [
        ("Budget.numbers", 3, 120, "Spreadsheet"),
        ("Cover.png", 1, 840, "Image"),
        ("Notes.md", 5, 4, "Text"),
        ("Q4 Report.pdf", 2, 2400, "PDF"),
        ("Trailer.mov", 4, 98_000, "Movie"),
    ]

    private var sortedFiles: [(name: String, date: Int, size: Int, kind: String)] {
        let sorted = files.sorted { a, b in
            switch field {
            case .name: a.name < b.name
            case .date: a.date < b.date
            case .size: a.size < b.size
            case .kind: a.kind < b.kind
            }
        }
        return direction == .ascending ? sorted : sorted.reversed()
    }

    var body: some View {
        DemoScreen(demo: .toolbarMenu) {
            Section("Sorted by \(field.rawValue), \(direction.rawValue.lowercased())") {
                ForEach(sortedFiles, id: \.name) { file in
                    LabeledContent(file.name, value: file.kind)
                }
            }
        }
        .toolbar {
            Menu {
                Picker("Sort By", selection: $field) {
                    ForEach(SortField.allCases) { Text($0.rawValue).tag($0) }
                }

                Picker("Order", systemImage: "arrow.up.arrow.down", selection: $direction) {
                    ForEach(SortDirection.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.menu)
            } label: {
                Label("Sort", systemImage: "arrow.up.arrow.down")
            }
        }
    }
}

// MARK: - 10. Reacting to changes

struct ReactingPickerDemo: View {
    @State private var plan: Plan = .free
    @State private var isLocked = false
    @State private var history: [String] = []

    var body: some View {
        DemoScreen(demo: .onChange) {
            Section {
                Picker("Plan", selection: $plan) {
                    Text("Free").tag(Plan.free)
                    Text("Pro").tag(Plan.pro)
                    Text("Team (contact sales)").tag(Plan.team)
                        .selectionDisabled(true)
                }
                .disabled(isLocked)
                .onChange(of: plan) { oldValue, newValue in
                    history.insert("\(oldValue.rawValue) → \(newValue.rawValue)", at: 0)
                }

                Toggle("Lock Plan", isOn: $isLocked)
            }

            Section("Changes") {
                if history.isEmpty {
                    Text("Pick a plan to see onChange fire")
                        .foregroundStyle(.secondary)
                }
                ForEach(Array(history.enumerated()), id: \.offset) { _, entry in
                    Label(entry, systemImage: "bolt.fill")
                }
            }
        }
    }
}
