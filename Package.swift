// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "power",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Power", targets: ["Power"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/energy", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main", traits: ["Quantity"]),
    ],
    targets: [
        .target(
            name: "Power",
            dependencies: [
                .product(name: "Quantity", package: "quantity"),
                .product(name: "Energy", package: "energy"),
                .product(name: "Time Quantity", package: "time"),
            ]
        ),
        .testTarget(
            name: "Power Tests",
            dependencies: [
                .target(name: "Power")
            ]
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
