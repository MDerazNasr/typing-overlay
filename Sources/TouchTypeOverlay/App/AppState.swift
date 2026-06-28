import Foundation

@MainActor
final class AppState: ObservableObject {
    @Published var isOverlayEnabled = false
    @Published var isTypingActive = false
    @Published var activeKey: KeyIdentity?
    @Published var activeFinger: Finger?
    @Published var activeAssignment: FingerAssignment?
    @Published var lastDisplayText: String?

    private let fingerMapping: any FingerMappingProviding

    init(fingerMapping: any FingerMappingProviding = StandardQwertyFingerMapping()) {
        self.fingerMapping = fingerMapping
    }

    func setActiveKey(_ key: KeyIdentity, displayText: String? = nil) {
        let assignment = fingerMapping.assignment(for: key)

        activeKey = key
        activeFinger = assignment.finger == .unknown ? nil : assignment.finger
        activeAssignment = assignment.finger == .unknown ? nil : assignment
        lastDisplayText = displayText ?? key.value
        isTypingActive = assignment.finger != .unknown
    }

    func clearActiveKey() {
        activeKey = nil
        activeFinger = nil
        activeAssignment = nil
        lastDisplayText = nil
        isTypingActive = false
    }
}
