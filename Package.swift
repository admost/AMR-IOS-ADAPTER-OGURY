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
        .package(url: "https://github.com/ogury/ogury-sdk-spm.git", .exact("5.4.0"))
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
            url: "https://github.com/admost/AMR-IOS-ADAPTER-OGURY/releases/download/5.4.0/AMRAdapterOgury.xcframework.zip",
            checksum: "09faaa26ae66a471e31c21df7a8f958a913f6b2f0ebaf26a9fecae11ac0c3844"
        )
    ]
)
