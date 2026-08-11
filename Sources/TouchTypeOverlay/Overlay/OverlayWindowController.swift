import AppKit
import Combine
import SwiftUI

@MainActor
final class OverlayWindowController: NSObject, NSWindowDelegate {
    private let panel: OverlayPanel
    private let positioning: OverlayPositioning
    private var windowSize: CGSize
    private var position: OverlayPosition
    private var customOrigin: CGPoint?
    private var isApplyingFrame = false
    private var cancellables: Set<AnyCancellable> = []

    init(
        appState: AppState,
        positioning: OverlayPositioning = OverlayPositioning(),
        windowSize: CGSize = CGSize(width: 340, height: 124),
        position: OverlayPosition = .bottomCenter
    ) {
        self.positioning = positioning
        self.windowSize = windowSize
        self.position = position
        self.customOrigin = nil

        let screenFrame = NSScreen.main?.visibleFrame ?? NSRect(x: 0, y: 0, width: 1440, height: 900)
        let contentFrame = positioning.frame(for: position, screenFrame: screenFrame, windowSize: windowSize)
        panel = OverlayPanel(contentRect: contentFrame)
        super.init()
        panel.delegate = self
        panel.contentView = NSHostingView(
            rootView: OverlayRootView(appState: appState) { key in
                appState.setActiveKey(key.identity, displayText: key.displayText)
            }
        )
        bindMouseEventHandling(to: appState)
    }

    func show() {
        reposition()
        panel.orderFrontRegardless()
    }

    func hide() {
        panel.orderOut(nil)
    }

    func reposition() {
        guard let screenFrame = NSScreen.main?.visibleFrame else {
            return
        }

        let frame: CGRect
        if let customOrigin {
            frame = CGRect(origin: customOrigin, size: windowSize)
        } else {
            frame = positioning.frame(for: position, screenFrame: screenFrame, windowSize: windowSize)
        }

        isApplyingFrame = true
        panel.setFrame(frame, display: true)
        isApplyingFrame = false
    }

    func setPosition(_ position: OverlayPosition) {
        self.position = position
        customOrigin = nil
        reposition()
    }

    private func bindMouseEventHandling(to appState: AppState) {
        appState.$isTypingActive
            .combineLatest(appState.$permissionStatus)
            .map { isTypingActive, permissionStatus in
                isTypingActive || permissionStatus == .denied
            }
            .removeDuplicates()
            .sink { [weak self] shouldAcceptMouseEvents in
                self?.panel.ignoresMouseEvents = !shouldAcceptMouseEvents
            }
            .store(in: &cancellables)
    }

    nonisolated func windowDidMove(_ notification: Notification) {
        Task { @MainActor in
            guard !self.isApplyingFrame else {
                return
            }

            self.customOrigin = self.panel.frame.origin
        }
    }

    nonisolated func windowDidResize(_ notification: Notification) {
        Task { @MainActor in
            guard !self.isApplyingFrame else {
                return
            }

            self.windowSize = self.panel.frame.size
            self.customOrigin = self.panel.frame.origin
        }
    }
}
