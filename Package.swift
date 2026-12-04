// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "witness-context",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Witness Context",
            targets: ["WitnessContext"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/witnesses", branch: "main")
    ],
    targets: [
        .target(
            name: "WitnessContext",
            dependencies: [
                .product(name: "Witnesses", package: "witnesses")
            ]
        ),
        .testTarget(
            name: "Witness Context Tests",
            dependencies: [.target(name: "WitnessContext")],
            path: "Tests"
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
