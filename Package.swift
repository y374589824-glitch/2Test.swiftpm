// swift-tools-version: 6.0
import PackageDescription
import AppleProductTypes

let package = Package(
    name: "2Test",
    platforms: [
        .iOS("18.0")
    ],
    products: [
        .iOSApplication(
            name: "2Test",
            targets: ["AppModule"],
            bundleIdentifier: "com.example.2test",
            teamIdentifier: "",
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .compass),
            accentColor: .presetColor(.blue),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown(.when(deviceFamilies: [.pad]))
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "AppModule",
            path: "Sources"
        )
    ]
)
