// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MultichainAddress",
    platforms: [.macOS(.v13), .iOS(.v16)],
    products: [
        .library(name: "MultichainAddress", targets: ["MultichainAddress"]),
    ],
    targets: [
        .target(name: "MultichainAddress"),
        .testTarget(name: "MultichainAddressTests", dependencies: ["MultichainAddress"]),
    ]
)
