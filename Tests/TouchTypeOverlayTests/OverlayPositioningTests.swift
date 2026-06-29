import XCTest
@testable import TouchTypeOverlay

final class OverlayPositioningTests: XCTestCase {
    func testBottomCenteredFrame() {
        let positioning = OverlayPositioning(bottomMargin: 24)
        let screen = CGRect(x: 0, y: 0, width: 1440, height: 900)
        let size = CGSize(width: 620, height: 170)

        let frame = positioning.bottomCenteredFrame(screenFrame: screen, windowSize: size)

        XCTAssertEqual(frame.origin.x, 410)
        XCTAssertEqual(frame.origin.y, 24)
        XCTAssertEqual(frame.size.width, 620)
        XCTAssertEqual(frame.size.height, 170)
    }
}
