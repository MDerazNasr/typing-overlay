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
    @Published private(set) var mappingProfile: FingerMappingProfile

    private var fingerMapping: any FingerMappingProviding
    private let inactivityTimer: InactivityTiming
    private lazy var typingActivityController = TypingActivityController(timer: inactivityTimer) { [weak self] in
        self?.clearActiveKeyFromInactivity()
    }

    var currentFingerMapping: any FingerMappingProviding {
        fingerMapping
    }

    var startingHandGuide: String {
        mappingProfile.startingHandGuide
    }

    convenience init(mappingProfile: FingerMappingProfile = .standard) {
        self.init(
            fingerMapping: mappingProfile.makeMapping(),
            mappingProfile: mappingProfile,
            inactivityTimer: InactivityTimer()
        )
    }

    init(
        fingerMapping: any FingerMappingProviding,
        mappingProfile: FingerMappingProfile = .standard,
        inactivityTimer: InactivityTiming
    ) {
        self.fingerMapping = fingerMapping
        self.mappingProfile = mappingProfile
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

    func setMappingProfile(_ mappingProfile: FingerMappingProfile) {
        self.mappingProfile = mappingProfile
        fingerMapping = mappingProfile.makeMapping()

        if let activeKey {
            setActiveKey(activeKey, displayText: lastDisplayText)
        }
    }

    private func clearActiveKeyFromInactivity() {
        activeKey = nil
        activeFinger = nil
        activeAssignment = nil
        lastDisplayText = nil
        isTypingActive = false
    }
}
