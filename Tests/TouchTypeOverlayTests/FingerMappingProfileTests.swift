import XCTest
@testable import TouchTypeOverlay

final class FingerMappingProfileTests: XCTestCase {
    func testProfilesExposeStartingHandGuides() {
        for profile in FingerMappingProfile.allCases {
            XCTAssertFalse(profile.menuTitle.isEmpty)
            XCTAssertFalse(profile.startingHandGuide.isEmpty)
        }
    }

    func testStandardProfileKeepsTraditionalDMapping() {
        let mapping = FingerMappingProfile.standard.makeMapping()

        XCTAssertEqual(mapping.assignment(for: KeyIdentity("D")).finger, .leftMiddle)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("J")).finger, .rightIndex)
    }

    func testArsenioProfileMovesDToLeftIndex() {
        let mapping = FingerMappingProfile.arsenio.makeMapping()

        XCTAssertEqual(mapping.assignment(for: KeyIdentity("D")).finger, .leftIndex)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("E")).finger, .leftMiddle)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("N")).finger, .rightIndex)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("I")).finger, .rightMiddle)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("O")).finger, .rightRing)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("Space")).finger, .thumb)
    }

    func testEveryVisibleKeyHasAssignmentInEveryProfile() {
        let keys = QwertyCompactLayout().rows.flatMap(\.keys)

        for profile in FingerMappingProfile.allCases {
            let mapping = profile.makeMapping()

            for key in keys {
                XCTAssertNotEqual(
                    mapping.assignment(for: key.identity).finger,
                    .unknown,
                    "\(profile.menuTitle) should map \(key.identity.value)"
                )
            }
        }
    }
}
