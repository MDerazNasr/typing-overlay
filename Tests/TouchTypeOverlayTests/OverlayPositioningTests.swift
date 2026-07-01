import XCTest
@testable import TouchTypeOverlay

final class OverlayPositioningTests: XCTestCase {
    func testTopTrailingFrame() {
        let positioning = OverlayPositioning(horizontalMargin: 32, verticalMargin: 24)
        let screen = CGRect(x: 0, y: 0, width: 1440, height: 900)
        let size = CGSize(width: 340, height: 108)

        let frame = positioning.topTrailingFrame(screenFrame: screen, windowSize: size)

        XCTAssertEqual(frame.origin.x, 1068)
        XCTAssertEqual(frame.origin.y, 768)
        XCTAssertEqual(frame.size.width, 340)
        XCTAssertEqual(frame.size.height, 108)
    }

    func testCornerFrames() {
        let positioning = OverlayPositioning(horizontalMargin: 32, verticalMargin: 24)
        let screen = CGRect(x: 0, y: 0, width: 1440, height: 900)
        let size = CGSize(width: 340, height: 108)

        XCTAssertEqual(
            positioning.frame(for: .topLeading, screenFrame: screen, windowSize: size).origin,
            CGPoint(x: 32, y: 768)
        )
        XCTAssertEqual(
            positioning.frame(for: .topTrailing, screenFrame: screen, windowSize: size).origin,
            CGPoint(x: 1068, y: 768)
        )
        XCTAssertEqual(
            positioning.frame(for: .bottomLeading, screenFrame: screen, windowSize: size).origin,
            CGPoint(x: 32, y: 24)
        )
        XCTAssertEqual(
            positioning.frame(for: .bottomCenter, screenFrame: screen, windowSize: size).origin,
            CGPoint(x: 550, y: 24)
        )
        XCTAssertEqual(
            positioning.frame(for: .bottomTrailing, screenFrame: screen, windowSize: size).origin,
            CGPoint(x: 1068, y: 24)
        )
    }
}
