import AppKit
import SwiftUI

@MainActor
final class OverlayWindowController {
    private let panel: OverlayPanel
    private let positioning: OverlayPositioning
    private let windowSize: CGSize

    init(
        appState: AppState,
        positioning: OverlayPositioning = OverlayPositioning(),
        windowSize: CGSize = CGSize(width: 680, height: 205)
    ) {
        self.positioning = positioning
        self.windowSize = windowSize

        let screenFrame = NSScreen.main?.visibleFrame ?? NSRect(x: 0, y: 0, width: 1440, height: 900)
        let contentFrame = positioning.bottomCenteredFrame(screenFrame: screenFrame, windowSize: windowSize)
        panel = OverlayPanel(contentRect: contentFrame)
        panel.contentView = NSHostingView(rootView: OverlayRootView(appState: appState))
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

        panel.setFrame(
            positioning.bottomCenteredFrame(screenFrame: screenFrame, windowSize: windowSize),
            display: true
        )
    }
}
