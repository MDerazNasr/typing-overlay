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
        configureApplicationIcon()
        overlayWindowController = OverlayWindowController(appState: appState, position: overlayPosition)
        overlayWindowController?.show()
        appState.isOverlayEnabled = true

        menuBarController = MenuBarController()
        menuBarController?.setPosition(overlayPosition)
        menuBarController?.onEnableOverlay = { [weak self] in
            self?.enableOverlay()
        }
        menuBarController?.onDisableOverlay = { [weak self] in
            self?.disableOverlay()
        }
        menuBarController?.onShowTestOverlay = { [weak self] in
            self?.showTestOverlay()
        }
        menuBarController?.onShowPermissionHelp = {
            PermissionSettingsOpener().openPermissionSettings()
        }
        menuBarController?.onSetPosition = { [weak self] position in
            self?.setOverlayPosition(position)
        }
        menuBarController?.onSetMappingProfile = { [weak self] profile in
            self?.setMappingProfile(profile)
        }
        menuBarController?.onQuit = {
            NSApp.terminate(nil)
        }

        keyboardInputController = KeyboardInputController(appState: appState)
        startKeyboardInput()
    }

    func applicationWillTerminate(_ notification: Notification) {
        keyboardInputController?.stop()
    }

    private func configureApplicationIcon() {
        guard let iconURL = Bundle.main.url(forResource: "AppIcon", withExtension: "png"),
              let icon = NSImage(contentsOf: iconURL) else {
            return
        }

        NSApp.applicationIconImage = icon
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
        menuBarController?.setPermissionStatus(appState.permissionStatus)
    }

    private func showTestOverlay() {
        appState.isOverlayEnabled = true
        menuBarController?.setOverlayEnabled(true)
        overlayWindowController?.show()
        appState.setActiveKey(KeyIdentity("T"))
    }

    private func setOverlayPosition(_ position: OverlayPosition) {
        overlayPosition = position
        overlayWindowController?.setPosition(position)
        menuBarController?.setPosition(position)
    }

    private func setMappingProfile(_ profile: FingerMappingProfile) {
        appState.setMappingProfile(profile)
        menuBarController?.setMappingProfile(profile)
    }
}
