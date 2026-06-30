import XCTest
@testable import TouchTypeOverlay

@MainActor
final class TypingActivityControllerTests: XCTestCase {
    func testTypingBecomesActiveOnKey() {
        let timer = ManualInactivityTimer()
        let controller = TypingActivityController(timer: timer) {}

        controller.registerTypingActivity()

        XCTAssertTrue(controller.state.isTypingActive)
        XCTAssertEqual(timer.scheduleCount, 1)
    }

    func testInactivityClearsTyping() {
        let timer = ManualInactivityTimer()
        var didExpire = false
        let controller = TypingActivityController(timer: timer) {
            didExpire = true
        }

        controller.registerTypingActivity()
        timer.fire()

        XCTAssertFalse(controller.state.isTypingActive)
        XCTAssertTrue(didExpire)
    }

    func testRepeatedKeyResetsTimer() {
        let timer = ManualInactivityTimer()
        let controller = TypingActivityController(timer: timer) {}

        controller.registerTypingActivity()
        controller.registerTypingActivity()

        XCTAssertTrue(controller.state.isTypingActive)
        XCTAssertEqual(timer.scheduleCount, 2)
        XCTAssertEqual(timer.cancelCount, 1)
    }

    func testOverlayDoesNotHideBeforeDelay() {
        let timer = ManualInactivityTimer()
        var didExpire = false
        let controller = TypingActivityController(timer: timer) {
            didExpire = true
        }

        controller.registerTypingActivity()

        XCTAssertTrue(controller.state.isTypingActive)
        XCTAssertFalse(didExpire)
    }

    func testDefaultInactivityDelayIsFourSeconds() {
        let timer = ManualInactivityTimer()
        let controller = TypingActivityController(timer: timer) {}

        controller.registerTypingActivity()

        XCTAssertEqual(timer.lastScheduledDelay, 4.0)
    }
}

@MainActor
private final class ManualInactivityTimer: InactivityTiming {
    private var action: (@MainActor () -> Void)?
    private(set) var scheduleCount = 0
    private(set) var cancelCount = 0
    private(set) var lastScheduledDelay: TimeInterval?

    func schedule(after delay: TimeInterval, _ action: @escaping @MainActor () -> Void) {
        if self.action != nil {
            cancelCount += 1
        }
        scheduleCount += 1
        lastScheduledDelay = delay
        self.action = action
    }

    func cancel() {
        cancelCount += 1
        action = nil
    }

    func fire() {
        let pendingAction = action
        action = nil
        pendingAction?()
    }
}
