// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "BarFeature",
    products: [
        .library(name: "BarFeature", targets: ["BarFeature"]),
    ],
    dependencies: [
        .package(path: "../../SharedPackages/Core"),
        .package(path: "../../SharedPackages/Analytics"),
    ],
    targets: [
        .target(name: "BarFeature", dependencies: ["Core", "Analytics"], path: "Sources"),
        .testTarget(name: "BarFeatureTests", dependencies: ["BarFeature"], path: "Tests"),
    ]
)
