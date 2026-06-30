import Foundation

@MainActor
final class AppState: ObservableObject {
    @Published var isOverlayEnabled = false
    @Published var isTypingActive = false
    @Published var activeKey: KeyIdentity?
    @Published var activeFinger: Finger?
    @Published var activeAssignment: FingerAssignment?
    @Published var lastDisplayText: String?
    @Published var permissionStatus: PermissionStatus = .unknown

    private let fingerMapping: any FingerMappingProviding
    private let inactivityTimer: InactivityTiming
    private lazy var typingActivityController = TypingActivityController(timer: inactivityTimer) { [weak self] in
        self?.clearActiveKeyFromInactivity()
    }

    convenience init(fingerMapping: any FingerMappingProviding = StandardQwertyFingerMapping()) {
        self.init(fingerMapping: fingerMapping, inactivityTimer: InactivityTimer())
    }

    init(
        fingerMapping: any FingerMappingProviding,
        inactivityTimer: InactivityTiming
    ) {
        self.fingerMapping = fingerMapping
        self.inactivityTimer = inactivityTimer
    }

    func setActiveKey(_ key: KeyIdentity, displayText: String? = nil) {
        let assignment = fingerMapping.assignment(for: key)

        activeKey = key
        activeFinger = assignment.finger == .unknown ? nil : assignment.finger
        activeAssignment = assignment.finger == .unknown ? nil : assignment
        lastDisplayText = displayText ?? key.value
        isTypingActive = assignment.finger != .unknown

        if assignment.finger == .unknown {
            typingActivityController.clearTypingActivity()
        } else {
            typingActivityController.registerTypingActivity()
        }
    }

    func clearActiveKey() {
        typingActivityController.clearTypingActivity()
        clearActiveKeyFromInactivity()
    }

    func setPermissionStatus(_ permissionStatus: PermissionStatus) {
        self.permissionStatus = permissionStatus
    }

    private func clearActiveKeyFromInactivity() {
        activeKey = nil
        activeFinger = nil
        activeAssignment = nil
        lastDisplayText = nil
        isTypingActive = false
    }
}
