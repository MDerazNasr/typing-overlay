import XCTest
@testable import TouchTypeOverlay

final class FingerMappingTests: XCTestCase {
    private var mapping: StandardQwertyFingerMapping!

    override func setUp() {
        super.setUp()
        mapping = StandardQwertyFingerMapping()
    }

    override func tearDown() {
        mapping = nil
        super.tearDown()
    }

    func testLeftPinkyAssignments() {
        assert(["`", "1", "Q", "A", "Z", "Tab", "CapsLock", "LeftShift", "Fn", "LeftControl", "LeftCommand"], mapTo: .leftPinky)
    }

    func testLeftRingAssignments() {
        assert(["2", "W", "S", "X"], mapTo: .leftRing)
    }

    func testLeftMiddleAssignments() {
        assert(["3", "E", "D", "C"], mapTo: .leftMiddle)
    }

    func testLeftIndexAssignments() {
        assert(["4", "5", "R", "T", "F", "G", "V", "B"], mapTo: .leftIndex)
    }

    func testRightIndexAssignments() {
        assert(["6", "7", "Y", "U", "H", "J", "N", "M"], mapTo: .rightIndex)
    }

    func testRightMiddleAssignments() {
        assert(["8", "I", "K", ","], mapTo: .rightMiddle)
    }

    func testRightRingAssignments() {
        assert(["9", "O", "L", "."], mapTo: .rightRing)
    }

    func testRightPinkyAssignments() {
        assert(["0", "-", "=", "P", "[", "]", ";", "'", "/", "\\", "RightShift", "RightCommand", "LeftArrow", "DownArrow", "UpArrow", "RightArrow", "Return", "Delete"], mapTo: .rightPinky)
    }

    func testThumbAssignment() {
        assert(["LeftAlt", "Space", "RightAlt"], mapTo: .thumb)
    }

    func testUnknownAssignment() {
        let unknownKey = KeyIdentity("F13")
        let assignment = mapping.assignment(for: unknownKey)

        XCTAssertEqual(assignment, FingerAssignment(key: unknownKey, finger: .unknown))
    }

    func testKeysForFinger() {
        let keys = mapping.keys(for: .leftIndex)

        XCTAssertTrue(keys.contains(KeyIdentity("T")))
        XCTAssertTrue(keys.contains(KeyIdentity("B")))
        XCTAssertFalse(keys.contains(KeyIdentity("Y")))
    }

    private func assert(_ keys: [String], mapTo finger: Finger, file: StaticString = #filePath, line: UInt = #line) {
        for key in keys {
            XCTAssertEqual(
                mapping.assignment(for: KeyIdentity(key)),
                FingerAssignment(key: KeyIdentity(key), finger: finger),
                file: file,
                line: line
            )
        }
    }
}
