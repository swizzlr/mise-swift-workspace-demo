// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Networking",
    products: [
        .library(name: "Networking", targets: ["Networking"]),
    ],
    dependencies: [
        .package(path: "../Core"),
        .package(path: "../Logging"),
    ],
    targets: [
        .target(name: "Networking", dependencies: ["Core", "Logging"], path: "Sources"),
        .testTarget(name: "NetworkingTests", dependencies: ["Networking"], path: "Tests"),
    ]
)
