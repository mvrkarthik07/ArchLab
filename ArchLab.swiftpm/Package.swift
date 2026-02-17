// swift-tools-version: 5.8
import PackageDescription
import AppleProductTypes

let package = Package(
    name: "ArchLab",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [
        .iOSApplication(
            name: "ArchLab",
            targets: ["AppModule"],
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .gear),
            accentColor: .presetColor(.cyan),
            supportedDeviceFamilies: [.pad, .phone],
            supportedInterfaceOrientations: [.portrait, .landscapeLeft, .landscapeRight]
        )
    ],
    targets: [
        .executableTarget(name: "AppModule", path: "Sources")
    ]
)