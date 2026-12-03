import SwiftUI

/// Every picker variation showcased by the app.
/// The raw value doubles as the launch argument (`-demo <rawValue>`) used to jump
/// straight into a screen when capturing screenshots.
enum DemoCase: String, CaseIterable, Identifiable, Hashable {
    case automatic
    case enumLabels
    case menu
    case segmented
    case wheel
    case inline
    case palette
    case navigationLink
    case toolbarMenu
    case onChange
    case dateStyles
    case dateComponents
    case multiDate
    case colorPicker

    var id: Self { self }

    var title: String {
        switch self {
        case .automatic: "Basic Picker (.automatic)"
        case .enumLabels: "Enum Options & Labels"
        case .menu: "Menu"
        case .segmented: "Segmented"
        case .wheel: "Wheel"
        case .inline: "Inline"
        case .palette: "Palette"
        case .navigationLink: "Navigation Link"
        case .toolbarMenu: "Picker in a Toolbar Menu"
        case .onChange: "Reacting to Changes"
        case .dateStyles: "DatePicker Styles"
        case .dateComponents: "Components & Ranges"
        case .multiDate: "MultiDatePicker"
        case .colorPicker: "ColorPicker"
        }
    }

    var summary: String {
        switch self {
        case .automatic:
            "Without .pickerStyle, SwiftUI picks a style for the context. On iOS that is a menu, both in a Form and on its own."
        case .enumLabels:
            "Drive options from a CaseIterable enum, use Label for icons and tag(Optional) for a None row."
        case .menu:
            ".menu shows the current value as a button and opens a menu. Sections group related options."
        case .segmented:
            ".segmented lays 2–5 short options side by side, perfect for filtering a list."
        case .wheel:
            ".wheel is the classic spinning picker. Put two side by side for hours and minutes."
        case .inline:
            ".inline lists every option as a checkmark row right inside the Form."
        case .palette:
            ".palette shows options as a row of icons or swatches inside a Menu or a context menu."
        case .navigationLink:
            ".navigationLink shows a row that pushes a full list of options, like Settings."
        case .toolbarMenu:
            "Pickers inside a Menu become submenus with checkmarks. Great for sort options in a toolbar."
        case .onChange:
            "Use onChange(of:) to react to a new value. .selectionDisabled blocks one option, .disabled the whole picker."
        case .dateStyles:
            "DatePicker comes in .compact, .graphical and .wheel styles."
        case .dateComponents:
            "displayedComponents picks date, time or both. A range limits which dates can be chosen."
        case .multiDate:
            "MultiDatePicker selects several dates at once, stored as a Set<DateComponents>."
        case .colorPicker:
            "ColorPicker opens the system color picker. Turn off opacity or swap in a custom label."
        }
    }

    var symbol: String {
        switch self {
        case .automatic: "filemenu.and.selection"
        case .enumLabels: "list.bullet"
        case .menu: "chevron.up.chevron.down"
        case .segmented: "rectangle.split.3x1"
        case .wheel: "dial.medium"
        case .inline: "checklist"
        case .palette: "paintpalette"
        case .navigationLink: "chevron.right.square"
        case .toolbarMenu: "arrow.up.arrow.down"
        case .onChange: "bolt.horizontal"
        case .dateStyles: "calendar"
        case .dateComponents: "clock"
        case .multiDate: "calendar.badge.plus"
        case .colorPicker: "eyedropper"
        }
    }

    var minimumOS: String {
        switch self {
        case .automatic, .enumLabels, .menu, .segmented, .wheel, .inline, .toolbarMenu, .dateComponents, .colorPicker:
            "iOS 14+"
        case .onChange: "iOS 17+"
        case .palette: "iOS 17+"
        case .navigationLink, .multiDate: "iOS 16+"
        case .dateStyles: "iOS 14+ (.compact, .graphical)"
        }
    }

    static let groups: [(String, [DemoCase])] = [
        ("Fundamentals", [.automatic, .enumLabels]),
        ("Picker Styles", [.menu, .segmented, .wheel, .inline, .palette, .navigationLink]),
        ("Beyond the Basics", [.toolbarMenu, .onChange]),
        ("DatePicker", [.dateStyles, .dateComponents, .multiDate]),
        ("ColorPicker", [.colorPicker]),
    ]

    static var fromLaunchArguments: DemoCase? {
        let args = ProcessInfo.processInfo.arguments
        guard let index = args.firstIndex(of: "-demo"), index + 1 < args.count else { return nil }
        return DemoCase(rawValue: args[index + 1])
    }
}
