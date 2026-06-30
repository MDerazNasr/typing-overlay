import AppKit

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    private let appState = AppState()
    private var overlayWindowController: OverlayWindowController?
    private var keyboardInputController: KeyboardInputController?

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)
        overlayWindowController = OverlayWindowController(appState: appState)
        overlayWindowController?.show()

        keyboardInputController = KeyboardInputController(appState: appState)
        keyboardInputController?.start()
    }

    func applicationWillTerminate(_ notification: Notification) {
        keyboardInputController?.stop()
    }
}
