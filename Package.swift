// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "AMRAdapterOgury",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "AMRAdapterOgury",
            targets: ["AMRAdapterOgury"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/admost/AMR-IOS-SDK.git", from: "1.5.85"),
        .package(url: "https://github.com/ogury/ogury-sdk-spm.git", .exact("5.3.1"))
    ],
    targets: [
        .target(
            name: "AMRAdapterOgury",
            dependencies: [
                "AMRAdapterOguryLib",
                .product(name: "OgurySdk", package: "ogury-sdk-spm"),
                .product(name: "AMRSDK", package: "AMR-IOS-SDK")
            ],
            path: "AMRAdapterOgury",
            exclude: ["Libs"],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        .binaryTarget(
            name: "AMRAdapterOguryLib",
            url: "https://github.com/admost/AMR-IOS-ADAPTER-OGURY/releases/download/5.3.1/AMRAdapterOgury.xcframework.zip",
            checksum: "1c3c42dd881258900f0bffd88a9c12c6dfa6e979287d73ccfa18fdf03097fdcc"
        )
    ]
)
