// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "TypingOverlay",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(name: "TypingOverlay", targets: ["TypingOverlay"])
    ],
    targets: [
        .executableTarget(
            name: "TypingOverlay",
            path: "Sources/TypingOverlay"
        )
    ]
)
