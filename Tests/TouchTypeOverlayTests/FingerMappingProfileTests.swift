import XCTest
@testable import TouchTypeOverlay

final class FingerMappingProfileTests: XCTestCase {
    func testProfilesExposeStartingGuides() {
        for profile in FingerMappingProfile.allCases {
            XCTAssertFalse(profile.menuTitle.isEmpty)
            XCTAssertFalse(profile.startingFingerGuide.isEmpty)
        }
    }

    func testTypistGeometryMovesDToLeftIndex() {
        let mapping = FingerMappingProfile.typistGeometry.makeMapping()

        XCTAssertEqual(mapping.assignment(for: KeyIdentity("D")).finger, .leftIndex)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("E")).finger, .leftMiddle)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("N")).finger, .rightIndex)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("I")).finger, .rightMiddle)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("O")).finger, .rightRing)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("Space")).finger, .thumb)
    }

    func testTypistGeometryUsesMiddleFingerForUAfterN() {
        let mapping = FingerMappingProfile.typistGeometry.makeMapping()

        XCTAssertEqual(mapping.assignment(for: KeyIdentity("U")).finger, .rightIndex)
        XCTAssertEqual(
            mapping.assignment(for: KeyIdentity("U"), previousKey: KeyIdentity("N")).finger,
            .rightMiddle
        )
    }

    func testEveryVisibleKeyHasAssignmentInEveryProfile() {
        let visibleKeys = QwertyCompactLayout().rows.flatMap(\.keys)

        for profile in FingerMappingProfile.allCases {
            let mapping = profile.makeMapping()

            for key in visibleKeys {
                XCTAssertNotEqual(
                    mapping.assignment(for: key.identity).finger,
                    .unknown,
                    "\(profile.menuTitle) should map \(key.displayText)"
                )
            }
        }
    }
}
