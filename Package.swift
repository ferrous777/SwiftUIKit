// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SwiftUI Testing",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "DesignSystem",
            targets: ["DesignSystem"]
        )
    ],
    targets: [
        .target(
            name: "DesignSystem",
            path: "Sources",
            sources: [
                "Components",
                "Core",
                "Natives",
                "Theme"
            ],
            resources: [
                .process("Resources")
            ]
        )
    ],
    swiftLanguageModes: [.v6]
)
