import AppKit

@MainActor
struct PermissionSettingsOpener {
    private let workspace: NSWorkspace

    init(workspace: NSWorkspace = .shared) {
        self.workspace = workspace
    }

    func openPermissionSettings() {
        for url in Self.permissionURLs {
            if workspace.open(url) {
                return
            }
        }
    }

    private static let permissionURLs = [
        URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"),
        URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_ListenEvent"),
        URL(fileURLWithPath: "/System/Library/PreferencePanes/Security.prefPane")
    ].compactMap { $0 }
}
