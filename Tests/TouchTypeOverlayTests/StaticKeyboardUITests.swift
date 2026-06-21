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

        XCTAssertEqual(rows[0], ["`\n~", "1\n!", "2\n@", "3\n#", "4\n$", "5\n%", "6\n^", "7\n&", "8\n*", "9\n(", "0\n)", "-\n_", "=\n+", "Delete"])
        XCTAssertEqual(rows[1], ["Tab", "Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P", "[\n{", "]\n}", "\\\n|"])
        XCTAssertEqual(rows[2], ["Caps", "A", "S", "D", "F", "G", "H", "J", "K", "L", ";\n:", "'\n\"", "Enter"])
        XCTAssertEqual(rows[3], ["Shift", "Z", "X", "C", "V", "B", "N", "M", ",\n<", ".\n>", "/\n?", "Shift"])
        XCTAssertEqual(rows[4], ["Ctrl", "Alt", "Space", "Alt", "Ctrl"])
    }
}
