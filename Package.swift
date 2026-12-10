// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "sendability",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Sendability", targets: ["Sendability"]),
        .library(name: "Sendability Test Support", targets: ["Sendability Test Support"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "Sendability",
            dependencies: [],
            path: "Sources/Sendability"
        ),
        .target(
            name: "Sendability Test Support",
            dependencies: [
                .target(name: "Sendability")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Sendability Tests",
            dependencies: [
                .target(name: "Sendability"),
                .target(name: "Sendability Test Support"),
            ],
            path: "Tests/Sendability Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
