enum FingerMappingProfile: CaseIterable, Equatable {
    case standard
    case typistGeometry

    var menuTitle: String {
        switch self {
        case .standard:
            return "Standard QWERTY"
        case .typistGeometry:
            return "Typist Geometry"
        }
    }

    var startingFingerGuide: String {
        switch self {
        case .standard:
            return "Start: A S D F / J K L ;, thumbs on Space"
        case .typistGeometry:
            return "Start: A S E R / N I O, right thumb Space; after N use middle for U"
        }
    }

    func makeMapping() -> any FingerMappingProviding {
        switch self {
        case .standard:
            return StandardQwertyFingerMapping()
        case .typistGeometry:
            return TypistGeometryFingerMapping()
        }
    }
}
