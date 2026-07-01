enum OverlayPosition: CaseIterable, Equatable {
    case topLeading
    case topTrailing
    case bottomLeading
    case bottomCenter
    case bottomTrailing

    var menuTitle: String {
        switch self {
        case .topLeading:
            return "Top Left"
        case .topTrailing:
            return "Top Right"
        case .bottomLeading:
            return "Bottom Left"
        case .bottomCenter:
            return "Bottom Center"
        case .bottomTrailing:
            return "Bottom Right"
        }
    }
}
