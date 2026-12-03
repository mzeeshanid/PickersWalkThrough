# PickersWalkThrough

![Mastering Pickers in SwiftUI](assets/cover.jpg)

The sample app for the article **[Mastering Pickers in SwiftUI: Every Style, With Examples](https://mzeeshan.me/blog/mastering-swiftui-pickers)**.

Each picker variation from the article has its own screen: the default `.automatic` picker, enum options with labels and an optional "None" row, and the `.menu`, `.segmented`, `.wheel`, `.inline`, `.palette` and `.navigationLink` styles. There are also screens for pickers inside a toolbar menu, `onChange` with `.selectionDisabled()`, the three `DatePicker` styles, date components and ranges, `MultiDatePicker`, and `ColorPicker`. Each row in the list shows the iOS version the API needs.

## Run

Open `PickersDemo.xcodeproj` in Xcode 16 or later and run it on an iOS 18+ simulator or device.

To open a screen directly, pass a launch argument: `-demo palette` opens the palette screen. On the DatePicker styles screen, `-dateStyle wheel` (or `compact`, `graphical`) picks the starting style.

Screen names: `automatic`, `enumLabels`, `menu`, `segmented`, `wheel`, `inline`, `palette`, `navigationLink`, `toolbarMenu`, `onChange`, `dateStyles`, `dateComponents`, `multiDate`, `colorPicker`.
