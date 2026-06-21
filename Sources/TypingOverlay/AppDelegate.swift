import AppKit
import ApplicationServices
import SwiftUI

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem?
    private var overlayController: OverlayWindowController?
    private var eventTap: KeyEventTap?
    private let typingState = TypingState()

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)

        overlayController = OverlayWindowController(typingState: typingState)
        overlayController?.show()

        configureStatusItem()
        startEventTap()
    }

    func applicationWillTerminate(_ notification: Notification) {
        eventTap?.stop()
    }

    private func configureStatusItem() {
        let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        item.button?.title = "⌨︎"
        item.button?.toolTip = "Typing Overlay"

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Show Overlay", action: #selector(showOverlay), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Hide Overlay", action: #selector(hideOverlay), keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Request Accessibility Permission", action: #selector(requestAccessibilityPermission), keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit Typing Overlay", action: #selector(quit), keyEquivalent: "q"))
        item.menu = menu

        statusItem = item
    }

    private func startEventTap() {
        eventTap = KeyEventTap { [weak self] keyInfo in
            DispatchQueue.main.async {
                self?.typingState.register(keyInfo)
            }
        }

        do {
            try eventTap?.start()
            typingState.permissionMessage = nil
        } catch {
            typingState.permissionMessage = "Enable Accessibility permission for Typing Overlay in System Settings."
            requestAccessibilityPermission()
        }
    }

    @objc private func showOverlay() {
        overlayController?.show()
    }

    @objc private func hideOverlay() {
        overlayController?.hide()
    }

    @objc private func requestAccessibilityPermission() {
        let options = [kAXTrustedCheckOptionPrompt.takeRetainedValue() as String: true] as CFDictionary
        _ = AXIsProcessTrustedWithOptions(options)
    }

    @objc private func quit() {
        NSApp.terminate(nil)
    }
}
