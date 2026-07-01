enum OverlayPosition: CaseIterable, Equatable {
    case topLeading
    case topTrailing
    case bottomLeading
    case bottomTrailing

    var menuTitle: String {
        switch self {
        case .topLeading:
            return "Top Left"
        case .topTrailing:
            return "Top Right"
        case .bottomLeading:
            return "Bottom Left"
        case .bottomTrailing:
            return "Bottom Right"
        }
    }
}
