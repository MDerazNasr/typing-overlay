import Foundation

@MainActor
final class TypingActivityController {
    private(set) var state = TypingActivityState()
    private let inactivityDelay: TimeInterval
    private let timer: InactivityTiming
    private let onInactivity: @MainActor () -> Void

    init(
        inactivityDelay: TimeInterval = 1.75,
        timer: InactivityTiming,
        onInactivity: @escaping @MainActor () -> Void
    ) {
        self.inactivityDelay = inactivityDelay
        self.timer = timer
        self.onInactivity = onInactivity
    }

    convenience init(
        inactivityDelay: TimeInterval = 1.75,
        onInactivity: @escaping @MainActor () -> Void
    ) {
        self.init(
            inactivityDelay: inactivityDelay,
            timer: InactivityTimer(),
            onInactivity: onInactivity
        )
    }

    func registerTypingActivity() {
        state.isTypingActive = true
        timer.schedule(after: inactivityDelay) { [weak self] in
            self?.expireInactivity()
        }
    }

    func clearTypingActivity() {
        timer.cancel()
        state.isTypingActive = false
    }

    private func expireInactivity() {
        state.isTypingActive = false
        onInactivity()
    }
}
