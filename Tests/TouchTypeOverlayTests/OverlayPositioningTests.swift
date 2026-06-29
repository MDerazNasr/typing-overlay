import XCTest
@testable import TouchTypeOverlay

final class OverlayPositioningTests: XCTestCase {
    func testTopTrailingFrame() {
        let positioning = OverlayPositioning(topMargin: 24, trailingMargin: 32)
        let screen = CGRect(x: 0, y: 0, width: 1440, height: 900)
        let size = CGSize(width: 340, height: 108)

        let frame = positioning.topTrailingFrame(screenFrame: screen, windowSize: size)

        XCTAssertEqual(frame.origin.x, 1068)
        XCTAssertEqual(frame.origin.y, 768)
        XCTAssertEqual(frame.size.width, 340)
        XCTAssertEqual(frame.size.height, 108)
    }
}
