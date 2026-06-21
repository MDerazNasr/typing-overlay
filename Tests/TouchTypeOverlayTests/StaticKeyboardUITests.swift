import XCTest
@testable import TouchTypeOverlay

final class StaticKeyboardUITests: XCTestCase {
    func testThemeValuesAreValid() {
        let theme = OverlayTheme.default

        XCTAssertGreaterThan(theme.overlayWidth, 0)
        XCTAssertGreaterThan(theme.overlayPadding, 0)
        XCTAssertGreaterThan(theme.keyHeight, 0)
        XCTAssertGreaterThan(theme.keyBaseWidth, 0)
        XCTAssertGreaterThan(theme.keySpacing, 0)
        XCTAssertGreaterThan(theme.rowSpacing, 0)
        XCTAssertGreaterThan(theme.keyCornerRadius, 0)
        XCTAssertGreaterThan(theme.overlayCornerRadius, 0)
        XCTAssertGreaterThan(theme.keyOpacity, 0)
        XCTAssertLessThanOrEqual(theme.keyOpacity, 1)
        XCTAssertGreaterThan(theme.overlayOpacity, 0)
        XCTAssertLessThanOrEqual(theme.overlayOpacity, 1)
    }

    func testEveryVisibleKeyHasFingerAssignment() {
        let layout = QwertyCompactLayout()
        let mapping = StandardQwertyFingerMapping()
        let visibleKeys = layout.rows.flatMap(\.keys)

        XCTAssertFalse(visibleKeys.isEmpty)

        for key in visibleKeys {
            let assignment = mapping.assignment(for: key.identity)

            XCTAssertEqual(assignment.key, key.identity)
            XCTAssertNotEqual(assignment.finger, .unknown, "\(key.displayText) should have a visible MVP assignment")
        }
    }

    func testCompactLayoutRowsMatchMVP() {
        let rows = QwertyCompactLayout().rows.map { $0.keys.map(\.displayText) }

        XCTAssertEqual(rows[0], ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"])
        XCTAssertEqual(rows[1], ["A", "S", "D", "F", "G", "H", "J", "K", "L", ";"])
        XCTAssertEqual(rows[2], ["Z", "X", "C", "V", "B", "N", "M", ",", ".", "/"])
        XCTAssertEqual(rows[3], ["Space"])
    }
}
