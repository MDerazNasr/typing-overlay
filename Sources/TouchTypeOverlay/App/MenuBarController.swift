import AppKit

@MainActor
final class MenuBarController: NSObject {
    var onEnableOverlay: (() -> Void)?
    var onDisableOverlay: (() -> Void)?
    var onShowTestOverlay: (() -> Void)?
    var onShowPermissionHelp: (() -> Void)?
    var onSetPosition: ((OverlayPosition) -> Void)?
    var onSetMappingProfile: ((FingerMappingProfile) -> Void)?
    var onQuit: (() -> Void)?

    private let statusItem: NSStatusItem
    private let menu = NSMenu()
    private let enableItem = NSMenuItem(title: "Enable Overlay", action: #selector(enableOverlay), keyEquivalent: "")
    private let disableItem = NSMenuItem(title: "Disable Overlay", action: #selector(disableOverlay), keyEquivalent: "")
    private let testOverlayItem = NSMenuItem(title: "Show Test Overlay", action: #selector(showTestOverlay), keyEquivalent: "")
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
        enableItem.isHidden = isEnabled
        disableItem.isHidden = !isEnabled
        statusItem.button?.image = Self.keyboardStatusImage(isEnabled: isEnabled, needsPermission: false)
    }

    func setPermissionStatus(_ permissionStatus: PermissionStatus) {
        switch permissionStatus {
        case .unknown:
            statusItem.button?.image = Self.keyboardStatusImage(isEnabled: true, needsPermission: false)
        case .granted:
            statusItem.button?.image = Self.keyboardStatusImage(isEnabled: true, needsPermission: false)
        case .denied:
            statusItem.button?.image = Self.keyboardStatusImage(isEnabled: true, needsPermission: true)
        }
    }

    private func configureStatusItem() {
        statusItem.button?.image = Self.keyboardStatusImage(isEnabled: true, needsPermission: false)
        statusItem.button?.toolTip = "TouchType Overlay"
    }

    private func configureMenu() {
        enableItem.target = self
        disableItem.target = self
        testOverlayItem.target = self
        let positionItem = NSMenuItem(title: "Position", action: nil, keyEquivalent: "")
        positionItem.submenu = positionMenu()
        let mappingItem = NSMenuItem(title: "Typing Method", action: nil, keyEquivalent: "")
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
        menu.addItem(testOverlayItem)
        menu.addItem(.separator())
        menu.addItem(positionItem)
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

    func setMappingProfile(_ profile: FingerMappingProfile) {
        for (itemProfile, item) in mappingProfileItems {
            item.state = itemProfile == profile ? .on : .off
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

        for profile in FingerMappingProfile.allCases {
            let item = NSMenuItem(
                title: profile.menuTitle,
                action: #selector(selectMappingProfile(_:)),
                keyEquivalent: ""
            )
            item.target = self
            item.representedObject = MappingProfileMenuValue(profile: profile)
            mappingProfileItems[profile] = item
            menu.addItem(item)

            let guideItem = NSMenuItem(title: profile.startingFingerGuide, action: nil, keyEquivalent: "")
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

    @objc private func showTestOverlay() {
        onShowTestOverlay?()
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

        onSetMappingProfile?(value.profile)
    }

    @objc private func quit() {
        onQuit?()
    }

    private static func keyboardStatusImage(isEnabled: Bool, needsPermission: Bool) -> NSImage {
        let size = NSSize(width: 20, height: 16)
        let image = NSImage(size: size)
        image.lockFocus()

        let color: NSColor = needsPermission ? .systemOrange : (isEnabled ? .labelColor : .disabledControlTextColor)
        color.setStroke()
        color.setFill()

        let outer = NSBezierPath(roundedRect: NSRect(x: 1.5, y: 3, width: 17, height: 10), xRadius: 2, yRadius: 2)
        outer.lineWidth = 1.4
        outer.stroke()

        for row in 0..<2 {
            for column in 0..<5 {
                let rect = NSRect(x: 4 + CGFloat(column) * 2.6, y: 5.2 + CGFloat(row) * 3.0, width: 1.4, height: 1.2)
                NSBezierPath(roundedRect: rect, xRadius: 0.4, yRadius: 0.4).fill()
            }
        }

        image.unlockFocus()
        image.isTemplate = !needsPermission
        return image
    }
}

private final class PositionMenuValue {
    let position: OverlayPosition

    init(position: OverlayPosition) {
        self.position = position
    }
}

private final class MappingProfileMenuValue {
    let profile: FingerMappingProfile

    init(profile: FingerMappingProfile) {
        self.profile = profile
    }
}
