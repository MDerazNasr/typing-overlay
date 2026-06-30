import XCTest
@testable import TouchTypeOverlay

@MainActor
final class KeyboardInputControllerTests: XCTestCase {
    func testKnownKeyCodeUpdatesAppState() {
        let appState = AppState()
        let controller = KeyboardInputController(
            appState: appState,
            translator: KeyCodeTranslator(),
            eventMonitor: StubKeyboardEventMonitor()
        )

        controller.handleKeyDown(keyCode: 17)

        XCTAssertEqual(appState.activeKey, KeyIdentity("T"))
        XCTAssertEqual(appState.activeFinger, .leftIndex)
        XCTAssertTrue(appState.isTypingActive)
    }

    func testUnknownKeyCodeDoesNotUpdateAppState() {
        let appState = AppState()
        let controller = KeyboardInputController(
            appState: appState,
            translator: KeyCodeTranslator(),
            eventMonitor: StubKeyboardEventMonitor()
        )

        controller.handleKeyDown(keyCode: 122)

        XCTAssertNil(appState.activeKey)
        XCTAssertNil(appState.activeFinger)
        XCTAssertFalse(appState.isTypingActive)
    }

    func testStartMarksPermissionGrantedWhenMonitorStarts() {
        let appState = AppState()
        let monitor = StubKeyboardEventMonitor(shouldStart: true)
        let controller = KeyboardInputController(
            appState: appState,
            translator: KeyCodeTranslator(),
            eventMonitor: monitor
        )

        controller.start()

        XCTAssertEqual(appState.permissionStatus, .granted)
        XCTAssertTrue(monitor.didStart)
    }

    func testStartMarksPermissionDeniedWhenMonitorFails() {
        let appState = AppState()
        let monitor = StubKeyboardEventMonitor(shouldStart: false)
        let controller = KeyboardInputController(
            appState: appState,
            translator: KeyCodeTranslator(),
            eventMonitor: monitor
        )

        controller.start()

        XCTAssertEqual(appState.permissionStatus, .denied)
        XCTAssertTrue(monitor.didStart)
    }

    func testMonitorCallbackUpdatesAppStateOnMainActor() async {
        let appState = AppState()
        let monitor = StubKeyboardEventMonitor()
        let controller = KeyboardInputController(
            appState: appState,
            translator: KeyCodeTranslator(),
            eventMonitor: monitor
        )

        controller.start()
        monitor.emit(keyCode: 40)
        await Task.yield()

        XCTAssertEqual(appState.activeKey, KeyIdentity("K"))
        XCTAssertEqual(appState.activeFinger, .rightMiddle)
    }

    func testStopDisconnectsMonitorCallback() async {
        let appState = AppState()
        let monitor = StubKeyboardEventMonitor()
        let controller = KeyboardInputController(
            appState: appState,
            translator: KeyCodeTranslator(),
            eventMonitor: monitor
        )

        controller.start()
        controller.stop()
        monitor.emit(keyCode: 17)
        await Task.yield()

        XCTAssertNil(appState.activeKey)
        XCTAssertTrue(monitor.didStop)
    }
}

private final class StubKeyboardEventMonitor: KeyboardEventMonitoring {
    var onKeyDown: ((UInt16) -> Void)?
    private(set) var didStart = false
    private(set) var didStop = false
    private let shouldStart: Bool

    init(shouldStart: Bool = true) {
        self.shouldStart = shouldStart
    }

    func start() -> Bool {
        didStart = true
        return shouldStart
    }

    func stop() {
        didStop = true
    }

    func emit(keyCode: UInt16) {
        onKeyDown?(keyCode)
    }
}
