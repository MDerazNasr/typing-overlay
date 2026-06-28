import XCTest
@testable import TouchTypeOverlay

final class FingerDisplayTests: XCTestCase {
    func testFingerDisplayNames() {
        XCTAssertEqual(Finger.leftIndex.displayName, "Left Index")
        XCTAssertEqual(Finger.rightMiddle.displayName, "Right Middle")
        XCTAssertEqual(Finger.thumb.displayName, "Thumb")
        XCTAssertEqual(Finger.unknown.displayName, "Unknown")
    }
}
