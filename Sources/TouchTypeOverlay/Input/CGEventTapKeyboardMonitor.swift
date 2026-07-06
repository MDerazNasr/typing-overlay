import ApplicationServices
import Foundation

final class CGEventTapKeyboardMonitor: KeyboardEventMonitoring {
    var onKeyDown: ((UInt16) -> Void)?

    private var eventTap: CFMachPort?
    private var runLoopSource: CFRunLoopSource?
    private static var didRequestPermissions = false

    func start() -> Bool {
        guard eventTap == nil else {
            return true
        }

        requestPermissionsIfNeeded()

        let eventMask = CGEventMask(
            (1 << CGEventType.keyDown.rawValue) |
            (1 << CGEventType.flagsChanged.rawValue)
        )
        let context = Unmanaged.passUnretained(self).toOpaque()

        guard let eventTap = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .listenOnly,
            eventsOfInterest: eventMask,
            callback: Self.eventTapCallback,
            userInfo: context
        ) else {
            return false
        }

        guard let runLoopSource = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, eventTap, 0) else {
            CFMachPortInvalidate(eventTap)
            return false
        }

        self.eventTap = eventTap
        self.runLoopSource = runLoopSource

        CFRunLoopAddSource(CFRunLoopGetMain(), runLoopSource, .commonModes)
        CGEvent.tapEnable(tap: eventTap, enable: true)
        return true
    }

    func stop() {
        if let eventTap {
            CGEvent.tapEnable(tap: eventTap, enable: false)
            CFMachPortInvalidate(eventTap)
        }

        if let runLoopSource {
            CFRunLoopRemoveSource(CFRunLoopGetMain(), runLoopSource, .commonModes)
        }

        eventTap = nil
        runLoopSource = nil
    }

    private static let eventTapCallback: CGEventTapCallBack = { _, type, event, userInfo in
        if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
            if let userInfo {
                let monitor = Unmanaged<CGEventTapKeyboardMonitor>
                    .fromOpaque(userInfo)
                    .takeUnretainedValue()
                if let eventTap = monitor.eventTap {
                    CGEvent.tapEnable(tap: eventTap, enable: true)
                }
            }
            return Unmanaged.passUnretained(event)
        }

        guard (type == .keyDown || type == .flagsChanged), let userInfo else {
            return Unmanaged.passUnretained(event)
        }

        let monitor = Unmanaged<CGEventTapKeyboardMonitor>
            .fromOpaque(userInfo)
            .takeUnretainedValue()
        let keyCode = UInt16(event.getIntegerValueField(.keyboardEventKeycode))
        monitor.onKeyDown?(keyCode)

        return Unmanaged.passUnretained(event)
    }

    private func requestPermissionsIfNeeded() {
        guard !Self.didRequestPermissions else {
            return
        }

        Self.didRequestPermissions = true

        if !AXIsProcessTrusted() {
            let options = [
                kAXTrustedCheckOptionPrompt.takeRetainedValue() as String: true
            ] as CFDictionary
            _ = AXIsProcessTrustedWithOptions(options)
        }

        if !CGPreflightListenEventAccess() {
            _ = CGRequestListenEventAccess()
        }
    }
}
