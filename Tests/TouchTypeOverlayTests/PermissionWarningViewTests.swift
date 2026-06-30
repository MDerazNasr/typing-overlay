import XCTest
@testable import TouchTypeOverlay

final class PermissionWarningViewTests: XCTestCase {
    func testWarningCopyExplainsPhysicalKeyPresses() {
        XCTAssertTrue(PermissionWarningView.message.contains("physical key presses"))
    }

    func testWarningCopyDoesNotClaimTypedWordsAreStored() {
        XCTAssertTrue(PermissionWarningView.message.contains("does not read or store typed words"))
    }

    func testWarningCopyMentionsSettingsAndRelaunch() {
        XCTAssertTrue(PermissionWarningView.actionHint.contains("System Settings"))
        XCTAssertTrue(PermissionWarningView.actionHint.contains("relaunch"))
    }
}
