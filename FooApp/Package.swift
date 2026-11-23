// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "FooApp",
    products: [.library(name: "FooApp", targets: ["FooApp"])],
    dependencies: [
        .package(path: "FooFeature"),
        .package(path: "../SharedPackages/Core"),
    ],
    targets: [
        .target(
            name: "FooApp",
            dependencies: [
                .product(name: "FooFeature", package: "FooFeature"),
                .product(name: "Core", package: "Core"),
            ],
            path: "Sources"
        ),
        .testTarget(name: "FooAppTests", dependencies: ["FooApp"], path: "Tests"),
    ]
)
