// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Base",
    products: [
        .library(name: "Base", targets: ["Base"]),
    ],
    targets: [
        .target(name: "Base", path: "Sources"),
        .testTarget(name: "BaseTests", dependencies: ["Base"], path: "Tests"),
    ]
)
