import XCTest
@testable import TouchTypeOverlay

@MainActor
final class AppStateTests: XCTestCase {
    func testSetActiveKeyUpdatesFinger() {
        let appState = AppState()

        appState.setActiveKey(KeyIdentity("T"))

        XCTAssertEqual(appState.activeKey, KeyIdentity("T"))
        XCTAssertEqual(appState.activeFinger, .leftIndex)
        XCTAssertEqual(appState.activeAssignment, FingerAssignment(key: KeyIdentity("T"), finger: .leftIndex))
        XCTAssertEqual(appState.lastDisplayText, "T")
        XCTAssertTrue(appState.isTypingActive)
    }

    func testUnknownKeyDoesNotCrash() {
        let appState = AppState()

        appState.setActiveKey(KeyIdentity("T"))
        appState.setActiveKey(KeyIdentity("F13"))

        XCTAssertEqual(appState.activeKey, KeyIdentity("F13"))
        XCTAssertNil(appState.activeFinger)
        XCTAssertNil(appState.activeAssignment)
        XCTAssertEqual(appState.lastDisplayText, "F13")
        XCTAssertFalse(appState.isTypingActive)
    }

    func testDisplayTextForLetter() {
        let appState = AppState()

        appState.setActiveKey(KeyIdentity("K"))

        XCTAssertEqual(appState.lastDisplayText, "K")
    }

    func testDisplayTextForSpace() {
        let appState = AppState()

        appState.setActiveKey(KeyIdentity("Space"), displayText: "Space")

        XCTAssertEqual(appState.lastDisplayText, "Space")
        XCTAssertEqual(appState.activeFinger, .thumb)
    }

    func testClearActiveKey() {
        let appState = AppState()

        appState.setActiveKey(KeyIdentity("K"))
        appState.clearActiveKey()

        XCTAssertNil(appState.activeKey)
        XCTAssertNil(appState.activeFinger)
        XCTAssertNil(appState.activeAssignment)
        XCTAssertNil(appState.lastDisplayText)
        XCTAssertFalse(appState.isTypingActive)
    }

    func testSetPermissionStatus() {
        let appState = AppState()

        appState.setPermissionStatus(.denied)

        XCTAssertEqual(appState.permissionStatus, .denied)
    }

    func testActiveKeyClearsOnTimeout() {
        let timer = ManualInactivityTimer()
        let appState = AppState(fingerMapping: StandardQwertyFingerMapping(), inactivityTimer: timer)

        appState.setActiveKey(KeyIdentity("T"))
        timer.fire()

        XCTAssertNil(appState.activeKey)
        XCTAssertNil(appState.activeFinger)
        XCTAssertNil(appState.activeAssignment)
        XCTAssertNil(appState.lastDisplayText)
        XCTAssertFalse(appState.isTypingActive)
    }

    func testRepresentativeVisibleKeysMatchExpectedLabels() {
        let appState = AppState()

        appState.setActiveKey(KeyIdentity("T"))
        XCTAssertEqual(appState.lastDisplayText, "T")
        XCTAssertEqual(appState.activeFinger, .leftIndex)

        appState.setActiveKey(KeyIdentity("K"))
        XCTAssertEqual(appState.lastDisplayText, "K")
        XCTAssertEqual(appState.activeFinger, .rightMiddle)

        appState.setActiveKey(KeyIdentity("Space"), displayText: "Space")
        XCTAssertEqual(appState.lastDisplayText, "Space")
        XCTAssertEqual(appState.activeFinger, .thumb)
    }

    func testEveryVisibleKeyUpdatesFinger() {
        let appState = AppState()
        let keys = QwertyCompactLayout().rows.flatMap(\.keys)

        for key in keys {
            appState.setActiveKey(key.identity, displayText: key.displayText)

            XCTAssertEqual(appState.activeKey, key.identity)
            XCTAssertEqual(appState.lastDisplayText, key.displayText)
            XCTAssertNotNil(appState.activeFinger, "\(key.displayText) should map to a finger")
            XCTAssertTrue(appState.isTypingActive)
        }
    }

    func testSetMappingProfileUpdatesActiveAssignment() {
        let appState = AppState()

        appState.setActiveKey(KeyIdentity("D"))
        XCTAssertEqual(appState.activeFinger, .leftMiddle)

        appState.setMappingProfile(.arsenio)

        XCTAssertEqual(appState.mappingProfile, .arsenio)
        XCTAssertEqual(appState.activeKey, KeyIdentity("D"))
        XCTAssertEqual(appState.activeFinger, .leftIndex)
    }

    func testStartingHandGuideReflectsMappingProfile() {
        let appState = AppState()

        XCTAssertEqual(appState.startingHandGuide, FingerMappingProfile.standard.startingHandGuide)

        appState.setMappingProfile(.arsenio)

        XCTAssertEqual(appState.startingHandGuide, FingerMappingProfile.arsenio.startingHandGuide)
    }
}

@MainActor
private final class ManualInactivityTimer: InactivityTiming {
    private var action: (@MainActor () -> Void)?

    func schedule(after delay: TimeInterval, _ action: @escaping @MainActor () -> Void) {
        self.action = action
    }

    func cancel() {
        action = nil
    }

    func fire() {
        let pendingAction = action
        action = nil
        pendingAction?()
    }
}
