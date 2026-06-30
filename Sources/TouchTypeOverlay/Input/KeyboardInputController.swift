import Foundation

@MainActor
final class KeyboardInputController {
    private let appState: AppState
    private let translator: any KeyCodeTranslating
    private let eventMonitor: any KeyboardEventMonitoring

    init(
        appState: AppState,
        translator: any KeyCodeTranslating = KeyCodeTranslator(),
        eventMonitor: any KeyboardEventMonitoring = CGEventTapKeyboardMonitor()
    ) {
        self.appState = appState
        self.translator = translator
        self.eventMonitor = eventMonitor
    }

    func start() {
        eventMonitor.onKeyDown = { [weak self] keyCode in
            Task { @MainActor in
                self?.handleKeyDown(keyCode: keyCode)
            }
        }

        if eventMonitor.start() {
            appState.setPermissionStatus(.granted)
        } else {
            appState.setPermissionStatus(.denied)
        }
    }

    func stop() {
        eventMonitor.stop()
        eventMonitor.onKeyDown = nil
    }

    func handleKeyDown(keyCode: UInt16) {
        guard let keyIdentity = translator.keyIdentity(for: keyCode) else {
            return
        }

        appState.setActiveKey(keyIdentity)
    }
}
