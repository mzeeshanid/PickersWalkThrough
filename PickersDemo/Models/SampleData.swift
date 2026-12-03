import SwiftUI

enum Flavor: String, CaseIterable, Identifiable {
    case chocolate, vanilla, strawberry, mint

    var id: Self { self }
    var title: String { rawValue.capitalized }
    var symbol: String {
        switch self {
        case .chocolate: "square.grid.2x2.fill"
        case .vanilla: "circle.hexagongrid.fill"
        case .strawberry: "heart.fill"
        case .mint: "leaf.fill"
        }
    }
}

enum SortField: String, CaseIterable, Identifiable {
    case name = "Name", date = "Date Modified", size = "Size", kind = "Kind"
    var id: Self { self }
}

enum SortDirection: String, CaseIterable, Identifiable {
    case ascending = "Ascending", descending = "Descending"
    var id: Self { self }
}

enum MailFilter: String, CaseIterable, Identifiable {
    case all = "All", unread = "Unread", flagged = "Flagged"
    var id: Self { self }
}

enum Appearance: String, CaseIterable, Identifiable {
    case system = "System", light = "Light", dark = "Dark"
    var id: Self { self }
}

enum Language: String, CaseIterable, Identifiable {
    case english = "English", arabic = "العربية", french = "Français", german = "Deutsch",
         japanese = "日本語", spanish = "Español", urdu = "اردو"
    var id: Self { self }
}

enum Plan: String, CaseIterable, Identifiable {
    case free = "Free", pro = "Pro", team = "Team"
    var id: Self { self }
}

enum TagColor: String, CaseIterable, Identifiable {
    case red, orange, yellow, green, blue, purple

    var id: Self { self }
    var title: String { rawValue.capitalized }
    var color: Color {
        switch self {
        case .red: .red
        case .orange: .orange
        case .yellow: .yellow
        case .green: .green
        case .blue: .blue
        case .purple: .purple
        }
    }
}

enum Reaction: String, CaseIterable, Identifiable {
    case like, love, laugh, flag

    var id: Self { self }
    var title: String { rawValue.capitalized }
    var symbol: String {
        switch self {
        case .like: "hand.thumbsup"
        case .love: "heart"
        case .laugh: "face.smiling"
        case .flag: "flag"
        }
    }
}

struct Message: Identifiable {
    let id = UUID()
    let sender: String
    let subject: String
    var isUnread = false
    var isFlagged = false

    static let samples: [Message] = [
        Message(sender: "Apple Developer", subject: "WWDC session videos are live", isUnread: true),
        Message(sender: "Sara", subject: "Design review notes", isFlagged: true),
        Message(sender: "GitHub", subject: "Your pull request was merged"),
        Message(sender: "Ahmed", subject: "Lunch on Friday?", isUnread: true, isFlagged: true),
        Message(sender: "TestFlight", subject: "Build 42 is ready to test"),
    ]
}
