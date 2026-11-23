// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "BarApp",
    products: [.library(name: "BarApp", targets: ["BarApp"])],
    dependencies: [
        .package(path: "BarFeature"),
        .package(path: "../SharedPackages/Core"),
    ],
    targets: [
        .target(
            name: "BarApp",
            dependencies: [
                .product(name: "BarFeature", package: "BarFeature"),
                .product(name: "Core", package: "Core"),
            ],
            path: "Sources"
        ),
        .testTarget(name: "BarAppTests", dependencies: ["BarApp"], path: "Tests"),
    ]
)
