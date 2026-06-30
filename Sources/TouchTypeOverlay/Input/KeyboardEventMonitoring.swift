protocol KeyboardEventMonitoring: AnyObject {
    var onKeyDown: ((UInt16) -> Void)? { get set }

    func start() -> Bool
    func stop()
}
