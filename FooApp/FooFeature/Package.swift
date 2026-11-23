// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "FooFeature",
    products: [
        .library(name: "FooFeature", targets: ["FooFeature"]),
    ],
    dependencies: [
        .package(path: "../../SharedPackages/Core"),
        .package(path: "../../SharedPackages/Networking"),
        .package(path: "../../SharedPackages/Analytics"),
    ],
    targets: [
        .target(name: "FooFeature", dependencies: ["Core", "Networking", "Analytics"], path: "Sources"),
        .testTarget(name: "FooFeatureTests", dependencies: ["FooFeature"], path: "Tests"),
    ]
)
