import SwiftUI

// MARK: - 3. Menu

struct MenuPickerDemo: View {
    @State private var font = "New York"

    var body: some View {
        DemoScreen(demo: .menu) {
            Section {
                Picker("Font", selection: $font) {
                    Section("Sans Serif") {
                        Text("SF Pro").tag("SF Pro")
                        Text("Avenir Next").tag("Avenir Next")
                    }
                    Section("Serif") {
                        Text("New York").tag("New York")
                        Text("Georgia").tag("Georgia")
                    }
                    Section("Monospaced") {
                        Text("SF Mono").tag("SF Mono")
                        Text("Menlo").tag("Menlo")
                    }
                }
                .pickerStyle(.menu)
            }

            Section("Preview") {
                Text("The quick brown fox jumps over the lazy dog.")
                    .font(previewFont)
                    .padding(.vertical, 4)
            }
        }
    }

    private var previewFont: Font {
        switch font {
        case "SF Pro": .system(.title3)
        case "New York": .system(.title3, design: .serif)
        case "SF Mono": .system(.title3, design: .monospaced)
        default: .custom(font, size: 20, relativeTo: .title3)
        }
    }
}

// MARK: - 4. Segmented

struct SegmentedPickerDemo: View {
    @State private var filter: MailFilter = .all

    private var messages: [Message] {
        Message.samples.filter { message in
            switch filter {
            case .all: true
            case .unread: message.isUnread
            case .flagged: message.isFlagged
            }
        }
    }

    var body: some View {
        DemoScreen(demo: .segmented) {
            Section {
                Picker("Filter", selection: $filter) {
                    ForEach(MailFilter.allCases) { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets())
            }

            Section("\(messages.count) messages") {
                ForEach(messages) { message in
                    HStack(alignment: .firstTextBaseline) {
                        Circle()
                            .fill(message.isUnread ? Color.accentColor : .clear)
                            .frame(width: 8, height: 8)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(message.sender).font(.headline)
                            Text(message.subject)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        if message.isFlagged {
                            Image(systemName: "flag.fill").foregroundStyle(.orange)
                        }
                    }
                }
            }
        }
    }
}

// MARK: - 5. Wheel

struct WheelPickerDemo: View {
    @State private var flavor: Flavor = .strawberry
    @State private var hours = 0
    @State private var minutes = 25

    var body: some View {
        DemoScreen(demo: .wheel) {
            Section("Single wheel") {
                Picker("Flavor", selection: $flavor) {
                    ForEach(Flavor.allCases) { flavor in
                        Text(flavor.title).tag(flavor)
                    }
                }
                .pickerStyle(.wheel)
            }

            Section("Timer: two wheels side by side") {
                HStack(spacing: 0) {
                    Picker("Hours", selection: $hours) {
                        ForEach(0..<24, id: \.self) { Text("\($0) h").tag($0) }
                    }
                    Picker("Minutes", selection: $minutes) {
                        ForEach(0..<60, id: \.self) { Text("\($0) min").tag($0) }
                    }
                }
                .pickerStyle(.wheel)
                .labelsHidden()

                ResultBadge(text: "\(hours)h \(minutes)m", systemImage: "timer")
            }
        }
    }
}

// MARK: - 6. Inline

struct InlinePickerDemo: View {
    @State private var appearance: Appearance = .system

    var body: some View {
        DemoScreen(demo: .inline) {
            Section {
                Picker("Appearance", selection: $appearance) {
                    ForEach(Appearance.allCases) { appearance in
                        Text(appearance.rawValue).tag(appearance)
                    }
                }
                .pickerStyle(.inline)
            }

            Section {
                ResultBadge(text: appearance.rawValue, systemImage: "circle.lefthalf.filled")
            }
        }
    }
}

// MARK: - 7. Palette

struct PalettePickerDemo: View {
    @State private var tag: TagColor = .orange
    @State private var reaction: Reaction? = .love

    var body: some View {
        DemoScreen(demo: .palette) {
            Section("Inside a Menu") {
                Menu {
                    Picker("Tag", selection: $tag) {
                        ForEach(TagColor.allCases) { color in
                            Label(color.title, systemImage: "circle.fill")
                                .tint(color.color)
                                .tag(color)
                        }
                    }
                    .pickerStyle(.palette)

                    Button("Rename", systemImage: "pencil") { }
                    Button("Duplicate", systemImage: "plus.square.on.square") { }
                } label: {
                    HStack {
                        Image(systemName: "circle.fill")
                            .foregroundStyle(tag.color)
                        Text("Q4 Report.pdf")
                            .foregroundStyle(.primary)
                        Spacer()
                        Text(tag.title)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            Section("Inside a context menu") {
                Text("Touch and hold this message")
                    .padding(.vertical, 8)
                    .contextMenu {
                        Picker("Reaction", selection: $reaction) {
                            ForEach(Reaction.allCases) { reaction in
                                Label(reaction.title, systemImage: reaction.symbol)
                                    .tag(Optional(reaction))
                            }
                        }
                        .pickerStyle(.palette)
                        .paletteSelectionEffect(.symbolVariant(.fill))

                        Button("Reply", systemImage: "arrowshape.turn.up.left") { }
                        Button("Copy", systemImage: "doc.on.doc") { }
                    }
            }

            Section {
                ResultBadge(text: reaction?.title ?? "No reaction",
                            systemImage: reaction.map { "\($0.symbol).fill" } ?? "circle.dashed",
                            tint: tag.color)
            }
        }
    }
}

// MARK: - 8. Navigation link

struct NavigationLinkPickerDemo: View {
    @State private var language: Language = .english
    @State private var flavor: Flavor = .vanilla

    var body: some View {
        DemoScreen(demo: .navigationLink) {
            Section {
                Picker("Language", systemImage: "globe", selection: $language) {
                    ForEach(Language.allCases) { language in
                        Text(language.rawValue).tag(language)
                    }
                }
                .pickerStyle(.navigationLink)

                Picker("Favorite Flavor", systemImage: "cup.and.saucer", selection: $flavor) {
                    ForEach(Flavor.allCases) { flavor in
                        Label(flavor.title, systemImage: flavor.symbol).tag(flavor)
                    }
                }
                .pickerStyle(.navigationLink)
            }
        }
    }
}
