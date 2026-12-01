// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorMute",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorMute",
            targets: ["MutePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "MutePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/MutePlugin",
            resources: [
                .process("Assets")
            ]),
        .testTarget(
            name: "MutePluginTests",
            dependencies: ["MutePlugin"],
            path: "ios/Tests/MutePluginTests")
    ]
)
