import SwiftUI

// MARK: - 11. DatePicker styles

struct DatePickerStylesDemo: View {
    enum Style: String, CaseIterable, Identifiable {
        case compact = "Compact", graphical = "Graphical", wheel = "Wheel"
        var id: Self { self }
    }

    @State private var date = Date.now
    @State private var style: Style = DatePickerStylesDemo.styleFromLaunchArguments

    var body: some View {
        DemoScreen(demo: .dateStyles) {
            Section {
                Picker("Style", selection: $style) {
                    ForEach(Style.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets())
            }

            Section {
                switch style {
                case .compact:
                    DatePicker("Meeting", selection: $date)
                        .datePickerStyle(.compact)
                case .graphical:
                    DatePicker("Meeting", selection: $date)
                        .datePickerStyle(.graphical)
                case .wheel:
                    DatePicker("Meeting", selection: $date)
                        .datePickerStyle(.wheel)
                        .labelsHidden()
                }
            }

            Section {
                ResultBadge(text: date.formatted(date: .abbreviated, time: .shortened),
                            systemImage: "calendar")
            }
        }
    }

    /// `-dateStyle wheel` opens the screen on a given style (used for screenshots).
    private static var styleFromLaunchArguments: Style {
        let args = ProcessInfo.processInfo.arguments
        guard let index = args.firstIndex(of: "-dateStyle"), index + 1 < args.count else { return .compact }
        return Style(rawValue: args[index + 1].capitalized) ?? .compact
    }
}

// MARK: - 12. Components & ranges

struct DatePickerComponentsDemo: View {
    @State private var alarm = Calendar.current.date(bySettingHour: 7, minute: 30, second: 0, of: .now)!
    @State private var checkIn = Date.now
    @State private var birthday = Calendar.current.date(byAdding: .year, value: -30, to: .now)!

    var body: some View {
        DemoScreen(demo: .dateComponents) {
            Section("Time only") {
                DatePicker("Alarm", selection: $alarm, displayedComponents: .hourAndMinute)
            }

            Section("Date only, today or later") {
                DatePicker("Check-in", selection: $checkIn, in: Date.now..., displayedComponents: .date)
            }

            Section("Date only, up to today") {
                DatePicker("Birthday", selection: $birthday, in: ...Date.now, displayedComponents: .date)
            }
        }
    }
}

// MARK: - 13. MultiDatePicker

struct MultiDatePickerDemo: View {
    @State private var workoutDays: Set<DateComponents> = []

    var body: some View {
        DemoScreen(demo: .multiDate) {
            Section {
                MultiDatePicker("Workout Days", selection: $workoutDays, in: Date.now...)
            }

            Section {
                ResultBadge(text: "\(workoutDays.count) days selected", systemImage: "figure.run")
            }
        }
    }
}

// MARK: - 14. ColorPicker

struct ColorPickerDemo: View {
    @State private var background = Color.orange.opacity(0.25)
    @State private var text = Color.primary
    @State private var accent = Color.pink

    var body: some View {
        DemoScreen(demo: .colorPicker) {
            Section {
                ColorPicker("Background", selection: $background)
                ColorPicker("Text", selection: $text, supportsOpacity: false)
                ColorPicker(selection: $accent) {
                    Label("Accent", systemImage: "paintbrush.pointed")
                }
            }

            Section("Preview") {
                VStack(alignment: .leading, spacing: 8) {
                    Image(systemName: "sparkles")
                        .font(.title)
                        .foregroundStyle(accent)
                    Text("Every Picker Style")
                        .font(.title2.bold())
                        .foregroundStyle(text)
                    Text("Menu, segmented, wheel, inline, palette and more.")
                        .foregroundStyle(text.opacity(0.7))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(background, in: .rect(cornerRadius: 16))
                .listRowInsets(EdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8))
            }
        }
    }
}
