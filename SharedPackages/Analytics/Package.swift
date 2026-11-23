// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Analytics",
    products: [
        .library(name: "Analytics", targets: ["Analytics"]),
    ],
    dependencies: [
        .package(path: "../Core"),
        .package(path: "../Logging"),
    ],
    targets: [
        .target(name: "Analytics", dependencies: ["Core", "Logging"], path: "Sources"),
        .testTarget(name: "AnalyticsTests", dependencies: ["Analytics"], path: "Tests"),
    ]
)
