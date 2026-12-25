// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "cipa-dc",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "CIPA DC", targets: ["CIPA DC"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/cipa-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "CIPA DC",
            dependencies: [
                .product(name: "CIPA", package: "cipa-publications")
            ]
        )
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
