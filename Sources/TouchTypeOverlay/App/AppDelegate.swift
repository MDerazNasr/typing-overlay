import AppKit

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    private let appState = AppState()
    private var overlayWindowController: OverlayWindowController?
    private var keyboardInputController: KeyboardInputController?
    private var menuBarController: MenuBarController?
    private var overlayPosition: OverlayPosition = .bottomCenter

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)
        overlayWindowController = OverlayWindowController(appState: appState, position: overlayPosition)
        overlayWindowController?.show()
        appState.isOverlayEnabled = true

        keyboardInputController = KeyboardInputController(appState: appState)
        startKeyboardInput()

        menuBarController = MenuBarController()
        menuBarController?.setPosition(overlayPosition)
        menuBarController?.setMappingProfile(appState.mappingProfile)
        menuBarController?.onEnableOverlay = { [weak self] in
            self?.enableOverlay()
        }
        menuBarController?.onDisableOverlay = { [weak self] in
            self?.disableOverlay()
        }
        menuBarController?.onShowPermissionHelp = {
            PermissionSettingsOpener().openPermissionSettings()
        }
        menuBarController?.onSetPosition = { [weak self] position in
            self?.setOverlayPosition(position)
        }
        menuBarController?.onSetMappingProfile = { [weak self] mappingProfile in
            self?.setMappingProfile(mappingProfile)
        }
        menuBarController?.onQuit = {
            NSApp.terminate(nil)
        }
    }

    func applicationWillTerminate(_ notification: Notification) {
        keyboardInputController?.stop()
    }

    private func enableOverlay() {
        appState.isOverlayEnabled = true
        menuBarController?.setOverlayEnabled(true)
        overlayWindowController?.show()
        startKeyboardInput()
    }

    private func disableOverlay() {
        appState.isOverlayEnabled = false
        menuBarController?.setOverlayEnabled(false)
        keyboardInputController?.stop()
        appState.clearActiveKey()
        overlayWindowController?.hide()
    }

    private func startKeyboardInput() {
        guard appState.isOverlayEnabled else {
            return
        }

        keyboardInputController?.start()
    }

    private func setOverlayPosition(_ position: OverlayPosition) {
        overlayPosition = position
        overlayWindowController?.setPosition(position)
        menuBarController?.setPosition(position)
    }

    private func setMappingProfile(_ mappingProfile: FingerMappingProfile) {
        appState.setMappingProfile(mappingProfile)
        menuBarController?.setMappingProfile(mappingProfile)
    }
}
