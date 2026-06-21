// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "TouchTypeOverlay",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(name: "TouchTypeOverlay", targets: ["TouchTypeOverlay"])
    ],
    targets: [
        .executableTarget(
            name: "TouchTypeOverlay",
            path: "Sources/TouchTypeOverlay"
        ),
        .testTarget(
            name: "TouchTypeOverlayTests",
            dependencies: ["TouchTypeOverlay"],
            path: "Tests/TouchTypeOverlayTests"
        )
    ]
)
