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

    func testThreeFingerProfileMapsProvidedZones() {
        let mapping = FingerMappingProfile.threeFinger.makeMapping()

        XCTAssertEqual(mapping.assignment(for: KeyIdentity("S")).finger, .leftRing)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("D")).finger, .leftMiddle)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("F")).finger, .leftMiddle)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("G")).finger, .leftIndex)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("N")).finger, .leftIndex)

        XCTAssertEqual(mapping.assignment(for: KeyIdentity("J")).finger, .rightIndex)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("K")).finger, .rightIndex)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("L")).finger, .rightMiddle)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("/")).finger, .rightMiddle)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("'")).finger, .rightRing)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("RightShift")).finger, .rightRing)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("Space")).finger, .thumb)
    }

    func testThreeFingerChordMappingUsesShortcutOverrides() {
        let commandMapping = ThreeFingerChordFingerMapping(modifiers: [.command])

        XCTAssertEqual(commandMapping.assignment(for: KeyIdentity("LeftCommand")).finger, .thumb)
        XCTAssertEqual(commandMapping.assignment(for: KeyIdentity("C")).finger, .leftIndex)
        XCTAssertEqual(commandMapping.assignment(for: KeyIdentity("V")).finger, .leftIndex)
        XCTAssertEqual(commandMapping.assignment(for: KeyIdentity("Z")).finger, .leftRing)
        XCTAssertEqual(commandMapping.assignment(for: KeyIdentity("Tab")).finger, .leftRing)

        let commandShiftMapping = ThreeFingerChordFingerMapping(modifiers: [.command, .shift])
        XCTAssertEqual(commandShiftMapping.assignment(for: KeyIdentity("LeftShift")).finger, .leftRing)
        XCTAssertEqual(commandShiftMapping.assignment(for: KeyIdentity("RightShift")).finger, .rightRing)
        XCTAssertEqual(commandShiftMapping.assignment(for: KeyIdentity("4")).finger, .leftMiddle)
        XCTAssertEqual(commandShiftMapping.assignment(for: KeyIdentity("Z")).finger, .leftMiddle)

        let fullChordMapping = ThreeFingerChordFingerMapping(modifiers: [.command, .option, .shift])
        XCTAssertEqual(fullChordMapping.assignment(for: KeyIdentity("LeftAlt")).finger, .thumb)
        XCTAssertEqual(fullChordMapping.assignment(for: KeyIdentity("V")).finger, .rightIndex)
    }

    func testThreeFingerChordMappingKeepsModifierSidesDistinct() {
        let mapping = ThreeFingerChordFingerMapping(heldModifierKeys: [
            KeyIdentity("LeftShift"),
            KeyIdentity("RightShift"),
            KeyIdentity("LeftControl"),
            KeyIdentity("RightControl")
        ])

        XCTAssertEqual(mapping.assignment(for: KeyIdentity("LeftShift")).finger, .leftRing)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("RightShift")).finger, .rightRing)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("LeftControl")).finger, .leftRing)
        XCTAssertEqual(mapping.assignment(for: KeyIdentity("RightControl")).finger, .rightRing)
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
