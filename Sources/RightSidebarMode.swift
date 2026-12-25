import AppKit

/// Mode shown in the right sidebar (the panel toggled by ⌘⌥B).
enum RightSidebarMode: String, CaseIterable, Codable, Sendable {
    case files
    case find
    case sessions
    case feed
    case dock
    case machines
    case customSidebar = "custom-sidebar"

    var label: String {
        switch self {
        case .files: return String(localized: "rightSidebar.mode.files", defaultValue: "Files")
        case .find: return String(localized: "rightSidebar.mode.find", defaultValue: "Find")
        case .sessions: return String(localized: "rightSidebar.mode.sessions", defaultValue: "Vault")
        case .feed: return String(localized: "rightSidebar.mode.feed", defaultValue: "Feed")
        case .dock: return String(localized: "rightSidebar.mode.dock", defaultValue: "Dock")
        case .machines: return String(localized: "rightSidebar.mode.machines", defaultValue: "Cloud")
        case .customSidebar: return Self.customSidebarLabel(name: FileExplorerState.persistedCustomSidebarName())
        }
    }

    static let customSidebarLabelMaxWidth: CGFloat = 120

    /// The Custom tab carries the name of its sidebar, like the sidebar
    /// toggle's menu does. A long name is cut short because the right sidebar
    /// never gets narrower than the selected tab's full label. The cut goes by
    /// width: a Japanese character is about twice as wide as a Latin letter.
    static func customSidebarLabel(name: String?) -> String {
        guard let name else {
            return String(localized: "rightSidebar.mode.customSidebar", defaultValue: "Custom")
        }
        let font = NSFont.systemFont(ofSize: RightSidebarChromeControlStyle.labelSize)
        func fits(_ text: String) -> Bool {
            (text as NSString).size(withAttributes: [.font: font]).width <= customSidebarLabelMaxWidth
        }
        guard !fits(name) else { return name }
        var start = name
        while !start.isEmpty, !fits(start + "…") { start.removeLast() }
        return start + "…"
    }

    var symbolName: String {
        switch self {
        case .files: return "folder"
        case .find: return "magnifyingglass"
        case .sessions: return "books.vertical"
        case .feed: return "dot.radiowaves.left.and.right"
        case .dock: return "dock.rectangle"
        case .machines: return "cloud"
        case .customSidebar: return "list.bullet.rectangle"
        }
    }

    var shortcutAction: KeyboardShortcutSettings.Action? {
        switch self {
        case .files: return .switchRightSidebarToFiles
        case .find: return .switchRightSidebarToFind
        case .sessions: return .switchRightSidebarToSessions
        case .feed: return .switchRightSidebarToFeed
        case .dock: return .switchRightSidebarToDock
        case .machines: return .switchRightSidebarToMachines
        case .customSidebar: return nil
        }
    }

    /// The effective shortcut for switching to this mode, including the
    /// positional default used by the Custom tab.
    var effectiveShortcut: StoredShortcut {
        shortcutAction.map { KeyboardShortcutSettings.shortcut(for: $0) }
            ?? KeyboardShortcutSettings.rightSidebarPositionalDefaultShortcut(for: self)
    }
}

extension RightSidebarMode {
    static let paneModes: [RightSidebarMode] = [.files, .find, .sessions, .machines]

    var canOpenAsPane: Bool {
        Self.paneModes.contains(self)
    }
}
