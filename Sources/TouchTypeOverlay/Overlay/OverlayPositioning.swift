import CoreGraphics

struct OverlayPositioning {
    let topMargin: CGFloat
    let trailingMargin: CGFloat

    init(topMargin: CGFloat = 24, trailingMargin: CGFloat = 24) {
        self.topMargin = topMargin
        self.trailingMargin = trailingMargin
    }

    func topTrailingFrame(screenFrame: CGRect, windowSize: CGSize) -> CGRect {
        CGRect(
            x: screenFrame.maxX - trailingMargin - windowSize.width,
            y: screenFrame.maxY - topMargin - windowSize.height,
            width: windowSize.width,
            height: windowSize.height
        )
    }
}
