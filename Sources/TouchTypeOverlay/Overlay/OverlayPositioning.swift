import CoreGraphics

struct OverlayPositioning {
    let horizontalMargin: CGFloat
    let verticalMargin: CGFloat

    init(horizontalMargin: CGFloat = 24, verticalMargin: CGFloat = 24) {
        self.horizontalMargin = horizontalMargin
        self.verticalMargin = verticalMargin
    }

    func topTrailingFrame(screenFrame: CGRect, windowSize: CGSize) -> CGRect {
        frame(for: .topTrailing, screenFrame: screenFrame, windowSize: windowSize)
    }

    func frame(for position: OverlayPosition, screenFrame: CGRect, windowSize: CGSize) -> CGRect {
        let x: CGFloat
        let y: CGFloat

        switch position {
        case .topLeading:
            x = screenFrame.minX + horizontalMargin
            y = screenFrame.maxY - verticalMargin - windowSize.height
        case .topTrailing:
            x = screenFrame.maxX - horizontalMargin - windowSize.width
            y = screenFrame.maxY - verticalMargin - windowSize.height
        case .bottomLeading:
            x = screenFrame.minX + horizontalMargin
            y = screenFrame.minY + verticalMargin
        case .bottomCenter:
            x = screenFrame.midX - windowSize.width / 2
            y = screenFrame.minY + verticalMargin
        case .bottomTrailing:
            x = screenFrame.maxX - horizontalMargin - windowSize.width
            y = screenFrame.minY + verticalMargin
        }

        return CGRect(
            x: x,
            y: y,
            width: windowSize.width,
            height: windowSize.height
        )
    }
}
