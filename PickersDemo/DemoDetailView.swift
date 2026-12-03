import SwiftUI

struct DemoDetailView: View {
    let demo: DemoCase

    var body: some View {
        switch demo {
        case .automatic: AutomaticPickerDemo()
        case .enumLabels: EnumPickerDemo()
        case .menu: MenuPickerDemo()
        case .segmented: SegmentedPickerDemo()
        case .wheel: WheelPickerDemo()
        case .inline: InlinePickerDemo()
        case .palette: PalettePickerDemo()
        case .navigationLink: NavigationLinkPickerDemo()
        case .toolbarMenu: ToolbarMenuPickerDemo()
        case .onChange: ReactingPickerDemo()
        case .dateStyles: DatePickerStylesDemo()
        case .dateComponents: DatePickerComponentsDemo()
        case .multiDate: MultiDatePickerDemo()
        case .colorPicker: ColorPickerDemo()
        }
    }
}
