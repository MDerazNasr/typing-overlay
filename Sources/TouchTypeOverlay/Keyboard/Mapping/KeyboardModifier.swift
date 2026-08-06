enum KeyboardModifier: Equatable, Hashable {
    case shift
    case command
    case option
    case control

    init?(key: KeyIdentity) {
        switch key.value {
        case "LeftShift", "RightShift":
            self = .shift
        case "LeftCommand", "RightCommand":
            self = .command
        case "LeftAlt", "RightAlt":
            self = .option
        case "LeftControl", "RightControl":
            self = .control
        default:
            return nil
        }
    }
}
