// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "SwiftUIKit",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v18),
        .macOS(.v15)
    ],
    products: [
        // Tokens and themes only, for apps that draw their own components.
        .library(name: "SwiftUIKitTokens", targets: ["SwiftUIKitTokens"]),
        // Components and styled native controls. Re-exports SwiftUIKitTokens.
        .library(name: "SwiftUIKit", targets: ["SwiftUIKit"])
    ],
    targets: [
        .target(name: "SwiftUIKitTokens"),
        .target(
            name: "SwiftUIKit",
            dependencies: ["SwiftUIKitTokens"],
            resources: [.process("Resources")]
        ),
        .testTarget(
            name: "SwiftUIKitTests",
            dependencies: ["SwiftUIKit"],
            exclude: ["__Snapshots__"]
        )
    ],
    swiftLanguageModes: [.v6]
)
