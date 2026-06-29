import AppKit

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    private let appState = AppState()
    private var overlayWindowController: OverlayWindowController?

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)
        overlayWindowController = OverlayWindowController(appState: appState)
        overlayWindowController?.show()
        appState.setActiveKey(KeyIdentity("T"))
    }
}
