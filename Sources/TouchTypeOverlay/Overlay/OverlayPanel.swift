import AppKit

final class OverlayPanel: NSPanel {
    private enum ResizeCorner {
        case bottomLeft
        case bottomRight
        case topLeft
        case topRight
    }

    private let resizeHandleSize: CGFloat = 18
    private let minimumOverlaySize = CGSize(width: 260, height: 95)
    private let maximumOverlaySize = CGSize(width: 680, height: 248)
    private var activeResizeCorner: ResizeCorner?
    private var resizeStartFrame = CGRect.zero
    private var resizeStartMouseLocation = CGPoint.zero

    init(contentRect: NSRect) {
        super.init(
            contentRect: contentRect,
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )

        backgroundColor = .clear
        isOpaque = false
        hasShadow = false
        ignoresMouseEvents = false
        isMovableByWindowBackground = true
        level = .floating
        hidesOnDeactivate = false
        isReleasedWhenClosed = false
        collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
    }

    override var canBecomeKey: Bool {
        false
    }

    override var canBecomeMain: Bool {
        false
    }

    override func mouseDown(with event: NSEvent) {
        guard let corner = resizeCorner(for: event.locationInWindow) else {
            super.mouseDown(with: event)
            return
        }

        activeResizeCorner = corner
        resizeStartFrame = frame
        resizeStartMouseLocation = screenLocation(for: event)
    }

    override func mouseDragged(with event: NSEvent) {
        guard let activeResizeCorner else {
            super.mouseDragged(with: event)
            return
        }

        let delta = CGPoint(
            x: screenLocation(for: event).x - resizeStartMouseLocation.x,
            y: screenLocation(for: event).y - resizeStartMouseLocation.y
        )
        setFrame(resizedFrame(from: resizeStartFrame, corner: activeResizeCorner, delta: delta), display: true)
    }

    override func mouseUp(with event: NSEvent) {
        activeResizeCorner = nil
        super.mouseUp(with: event)
    }

    private func resizeCorner(for location: CGPoint) -> ResizeCorner? {
        let maxX = frame.width
        let maxY = frame.height
        let isLeft = location.x <= resizeHandleSize
        let isRight = location.x >= maxX - resizeHandleSize
        let isBottom = location.y <= resizeHandleSize
        let isTop = location.y >= maxY - resizeHandleSize

        switch (isLeft, isRight, isBottom, isTop) {
        case (true, false, true, false):
            return .bottomLeft
        case (false, true, true, false):
            return .bottomRight
        case (true, false, false, true):
            return .topLeft
        case (false, true, false, true):
            return .topRight
        default:
            return nil
        }
    }

    private func screenLocation(for event: NSEvent) -> CGPoint {
        convertPoint(toScreen: event.locationInWindow)
    }

    private func resizedFrame(from frame: CGRect, corner: ResizeCorner, delta: CGPoint) -> CGRect {
        var newFrame = frame

        switch corner {
        case .bottomLeft:
            newFrame.origin.x += delta.x
            newFrame.origin.y += delta.y
            newFrame.size.width -= delta.x
            newFrame.size.height -= delta.y
        case .bottomRight:
            newFrame.origin.y += delta.y
            newFrame.size.width += delta.x
            newFrame.size.height -= delta.y
        case .topLeft:
            newFrame.origin.x += delta.x
            newFrame.size.width -= delta.x
            newFrame.size.height += delta.y
        case .topRight:
            newFrame.size.width += delta.x
            newFrame.size.height += delta.y
        }

        return constrainedFrame(newFrame, anchoredAt: corner)
    }

    private func constrainedFrame(_ frame: CGRect, anchoredAt corner: ResizeCorner) -> CGRect {
        var constrained = frame
        let width = min(max(constrained.width, minimumOverlaySize.width), maximumOverlaySize.width)
        let height = min(max(constrained.height, minimumOverlaySize.height), maximumOverlaySize.height)

        if corner == .bottomLeft || corner == .topLeft {
            constrained.origin.x += constrained.width - width
        }

        if corner == .bottomLeft || corner == .bottomRight {
            constrained.origin.y += constrained.height - height
        }

        constrained.size = CGSize(width: width, height: height)
        return constrained
    }
}
