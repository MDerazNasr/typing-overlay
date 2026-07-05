import AppKit

@MainActor
final class MenuBarController: NSObject {
    var onEnableOverlay: (() -> Void)?
    var onDisableOverlay: (() -> Void)?
    var onShowPermissionHelp: (() -> Void)?
    var onSetPosition: ((OverlayPosition) -> Void)?
    var onSetMappingProfile: ((FingerMappingProfile) -> Void)?
    var onQuit: (() -> Void)?

    private let statusItem: NSStatusItem
    private let menu = NSMenu()
    private let enableItem = NSMenuItem(title: "Enable Overlay", action: #selector(enableOverlay), keyEquivalent: "")
    private let disableItem = NSMenuItem(title: "Disable Overlay", action: #selector(disableOverlay), keyEquivalent: "")
    private var positionItems: [OverlayPosition: NSMenuItem] = [:]
    private var mappingProfileItems: [FingerMappingProfile: NSMenuItem] = [:]

    override init() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        super.init()
        configureStatusItem()
        configureMenu()
        setOverlayEnabled(true)
        setPosition(.bottomCenter)
        setMappingProfile(.standard)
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
        let positionItem = NSMenuItem(title: "Position", action: nil, keyEquivalent: "")
        positionItem.submenu = positionMenu()
        let mappingItem = NSMenuItem(title: "Typing Mode", action: nil, keyEquivalent: "")
        mappingItem.submenu = mappingProfileMenu()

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
        menu.addItem(positionItem)
        menu.addItem(.separator())
        menu.addItem(mappingItem)
        menu.addItem(.separator())
        menu.addItem(permissionItem)
        menu.addItem(.separator())
        menu.addItem(quitItem)

        statusItem.menu = menu
    }

    func setPosition(_ position: OverlayPosition) {
        for (itemPosition, item) in positionItems {
            item.state = itemPosition == position ? .on : .off
        }
    }

    func setMappingProfile(_ mappingProfile: FingerMappingProfile) {
        for (itemProfile, item) in mappingProfileItems {
            item.state = itemProfile == mappingProfile ? .on : .off
        }
    }

    private func positionMenu() -> NSMenu {
        let menu = NSMenu()

        for position in OverlayPosition.allCases {
            let item = NSMenuItem(
                title: position.menuTitle,
                action: #selector(selectPosition(_:)),
                keyEquivalent: ""
            )
            item.target = self
            item.representedObject = PositionMenuValue(position: position)
            positionItems[position] = item
            menu.addItem(item)
        }

        return menu
    }

    private func mappingProfileMenu() -> NSMenu {
        let menu = NSMenu()

        for mappingProfile in FingerMappingProfile.allCases {
            let item = NSMenuItem(
                title: mappingProfile.menuTitle,
                action: #selector(selectMappingProfile(_:)),
                keyEquivalent: ""
            )
            item.target = self
            item.representedObject = MappingProfileMenuValue(mappingProfile: mappingProfile)
            mappingProfileItems[mappingProfile] = item
            menu.addItem(item)

            let guideItem = NSMenuItem(title: mappingProfile.startingHandGuide, action: nil, keyEquivalent: "")
            guideItem.isEnabled = false
            menu.addItem(guideItem)
        }

        return menu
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

    @objc private func selectPosition(_ sender: NSMenuItem) {
        guard let value = sender.representedObject as? PositionMenuValue else {
            return
        }

        onSetPosition?(value.position)
    }

    @objc private func selectMappingProfile(_ sender: NSMenuItem) {
        guard let value = sender.representedObject as? MappingProfileMenuValue else {
            return
        }

        onSetMappingProfile?(value.mappingProfile)
    }

    @objc private func quit() {
        onQuit?()
    }
}

private final class PositionMenuValue {
    let position: OverlayPosition

    init(position: OverlayPosition) {
        self.position = position
    }
}

private final class MappingProfileMenuValue {
    let mappingProfile: FingerMappingProfile

    init(mappingProfile: FingerMappingProfile) {
        self.mappingProfile = mappingProfile
    }
}
