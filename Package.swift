// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "KeySmith",
    platforms: [
        .macOS(.v14),
    ],
    targets: [
        .executableTarget(
            name: "KeySmith",
            path: "Sources/KeySmith",
            linkerSettings: [
                .linkedFramework("AppKit"),
            ]
        ),
    ]
)
