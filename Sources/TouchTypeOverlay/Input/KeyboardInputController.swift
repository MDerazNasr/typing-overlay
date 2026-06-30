import Foundation

@MainActor
final class KeyboardInputController {
    private let appState: AppState
    private let translator: any KeyCodeTranslating
    private let eventMonitor: any KeyboardEventMonitoring
    private var isRunning = false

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
        stop()

        eventMonitor.onKeyDown = { [weak self] keyCode in
            Task { @MainActor in
                self?.handleMonitoredKeyDown(keyCode: keyCode)
            }
        }

        if eventMonitor.start() {
            isRunning = true
            appState.setPermissionStatus(.granted)
        } else {
            isRunning = false
            appState.setPermissionStatus(.denied)
        }
    }

    func stop() {
        isRunning = false
        eventMonitor.stop()
        eventMonitor.onKeyDown = nil
    }

    func handleKeyDown(keyCode: UInt16) {
        guard let keyIdentity = translator.keyIdentity(for: keyCode) else {
            return
        }

        appState.setActiveKey(keyIdentity)
    }

    private func handleMonitoredKeyDown(keyCode: UInt16) {
        guard isRunning else {
            return
        }

        handleKeyDown(keyCode: keyCode)
    }
}
