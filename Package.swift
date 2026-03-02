// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "2Test",
    platforms: [
        .iOS(.v16),
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "2Test",
            targets: ["2Test"]
        )
    ],
    targets: [
        .target(
            name: "2Test",
            dependencies: [],
            path: "Sources"
        ),
        .testTarget(
            name: "2TestTests",
            dependencies: ["2Test"],
            path: "Tests"
        )
    ]
)
