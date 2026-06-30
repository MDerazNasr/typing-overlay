import AppKit

@MainActor
final class MenuBarController: NSObject {
    var onEnableOverlay: (() -> Void)?
    var onDisableOverlay: (() -> Void)?
    var onShowPermissionHelp: (() -> Void)?
    var onQuit: (() -> Void)?

    private let statusItem: NSStatusItem
    private let menu = NSMenu()
    private let enableItem = NSMenuItem(title: "Enable Overlay", action: #selector(enableOverlay), keyEquivalent: "")
    private let disableItem = NSMenuItem(title: "Disable Overlay", action: #selector(disableOverlay), keyEquivalent: "")

    override init() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        super.init()
        configureStatusItem()
        configureMenu()
        setOverlayEnabled(true)
    }

    func setOverlayEnabled(_ isEnabled: Bool) {
        enableItem.isEnabled = !isEnabled
        disableItem.isEnabled = isEnabled
        statusItem.button?.title = isEnabled ? "TouchType" : "TouchType Off"
    }

    private func configureStatusItem() {
        statusItem.button?.title = "TouchType"
        statusItem.button?.toolTip = "TouchType Overlay"
    }

    private func configureMenu() {
        enableItem.target = self
        disableItem.target = self

        let permissionItem = NSMenuItem(
            title: "Open Permission Settings",
            action: #selector(showPermissionHelp),
            keyEquivalent: ""
        )
        permissionItem.target = self

        let quitItem = NSMenuItem(
            title: "Quit TouchType Overlay",
            action: #selector(quit),
            keyEquivalent: "q"
        )
        quitItem.target = self

        menu.addItem(enableItem)
        menu.addItem(disableItem)
        menu.addItem(.separator())
        menu.addItem(permissionItem)
        menu.addItem(.separator())
        menu.addItem(quitItem)

        statusItem.menu = menu
    }

    @objc private func enableOverlay() {
        onEnableOverlay?()
    }

    @objc private func disableOverlay() {
        onDisableOverlay?()
    }

    @objc private func showPermissionHelp() {
        onShowPermissionHelp?()
    }

    @objc private func quit() {
        onQuit?()
    }
}
