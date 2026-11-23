// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Logging",
    products: [
        .library(name: "Logging", targets: ["Logging"]),
    ],
    dependencies: [
        .package(path: "../Base"),
    ],
    targets: [
        .target(name: "Logging", dependencies: ["Base"], path: "Sources"),
        .testTarget(name: "LoggingTests", dependencies: ["Logging"], path: "Tests"),
    ]
)
