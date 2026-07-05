import XCTest
@testable import TouchTypeOverlay

final class StaticKeyboardUITests: XCTestCase {
    func testThemeValuesAreValid() {
        let theme = OverlayTheme.default

        XCTAssertGreaterThan(theme.overlayWidth, 0)
        XCTAssertGreaterThan(theme.overlayPadding, 0)
        XCTAssertGreaterThan(theme.keyHeight, 0)
        XCTAssertGreaterThan(theme.keySpacing, 0)
        XCTAssertGreaterThan(theme.rowSpacing, 0)
        XCTAssertGreaterThan(theme.keyCornerRadius, 0)
        XCTAssertGreaterThan(theme.overlayCornerRadius, 0)
        XCTAssertGreaterThan(theme.keyOpacity, 0)
        XCTAssertLessThanOrEqual(theme.keyOpacity, 1)
        XCTAssertGreaterThan(theme.overlayOpacity, 0)
        XCTAssertLessThanOrEqual(theme.overlayOpacity, 1)
        XCTAssertGreaterThanOrEqual(theme.inactiveOverlayOpacity, 0)
        XCTAssertLessThanOrEqual(theme.inactiveOverlayOpacity, 1)
        XCTAssertGreaterThan(theme.fadeInDuration, 0)
        XCTAssertGreaterThan(theme.fadeOutDuration, 0)
        XCTAssertFalse(theme.keyFontName.isEmpty)
        XCTAssertGreaterThan(theme.fingerLabelHeight, theme.keyHeight)
    }

    func testEveryVisibleKeyHasFingerAssignment() {
        let layout = QwertyCompactLayout()
        let visibleKeys = layout.rows.flatMap(\.keys)

        XCTAssertFalse(visibleKeys.isEmpty)

        for profile in FingerMappingProfile.allCases {
            let mapping = profile.makeMapping()

            for key in visibleKeys {
                let assignment = mapping.assignment(for: key.identity)

                XCTAssertEqual(assignment.key, key.identity)
                XCTAssertNotEqual(
                    assignment.finger,
                    .unknown,
                    "\(key.displayText) should have a visible assignment in \(profile.menuTitle)"
                )
            }
        }
    }

    func testCompactLayoutRowsMatchMVP() {
        let rows = QwertyCompactLayout().rows.map { $0.keys.map(\.displayText) }

        XCTAssertEqual(rows[0], ["~", "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-", "+", "Backspace"])
        XCTAssertEqual(rows[1], ["Tab", "Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P", "{", "}", "|"])
        XCTAssertEqual(rows[2], ["Caps", "A", "S", "D", "F", "G", "H", "J", "K", "L", ";", "'", "Enter"])
        XCTAssertEqual(rows[3], ["Shift", "Z", "X", "C", "V", "B", "N", "M", ",", ".", "/", "Shift"])
        XCTAssertEqual(rows[4], ["fn", "Ctrl", "Alt", "Cmd", "Spacebar", "Cmd", "Alt", "Left", "Down", "Up", "Right"])
    }

    func testCompactLayoutRowsUseUniformWidthUnits() {
        let rowWidths = QwertyCompactLayout().rows.map(\.totalKeyWidth)

        XCTAssertEqual(rowWidths, [15, 15, 15, 15, 15])
    }
}
