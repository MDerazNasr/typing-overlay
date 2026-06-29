import CoreGraphics

struct OverlayPositioning {
    let bottomMargin: CGFloat

    init(bottomMargin: CGFloat = 28) {
        self.bottomMargin = bottomMargin
    }

    func bottomCenteredFrame(screenFrame: CGRect, windowSize: CGSize) -> CGRect {
        CGRect(
            x: screenFrame.midX - windowSize.width / 2,
            y: screenFrame.minY + bottomMargin,
            width: windowSize.width,
            height: windowSize.height
        )
    }
}
