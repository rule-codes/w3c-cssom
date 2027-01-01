// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "w3c-cssom",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "W3C CSSOM",
            targets: ["W3C CSSOM"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-fetch", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-mimesniff", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "W3C CSSOM",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "W3C", package: "w3c-publications"),
                .product(name: "WHATWG Fetch", package: "whatwg-fetch"),
                .product(name: "WHATWG Mimesniff", package: "whatwg-mimesniff"),
            ]
        ),
        .testTarget(
            name: "W3C CSSOM Tests",
            dependencies: [
                .target(name: "W3C CSSOM"),
                .product(name: "Byte", package: "byte"),
                .product(name: "WHATWG Mimesniff", package: "whatwg-mimesniff"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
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
