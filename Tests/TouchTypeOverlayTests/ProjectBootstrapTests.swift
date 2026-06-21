import XCTest
@testable import TouchTypeOverlay

final class ProjectBootstrapTests: XCTestCase {
    @MainActor
    func testInitialAppStateDisablesOverlay() {
        let appState = AppState()

        XCTAssertFalse(appState.isOverlayEnabled)
    }
}
