// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "flutter_trust_wallet_core",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "flutter-trust-wallet-core", targets: ["flutter_trust_wallet_core"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "flutter_trust_wallet_core",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "WalletCore",
                "WalletCoreSwiftProtobuf",
            ],
            resources: []
        ),
        // Prebuilt Trust Wallet Core binaries (built in a separate repository).
        .binaryTarget(
            name: "WalletCore",
            path: "Frameworks/WalletCore.xcframework"
        ),
        .binaryTarget(
            name: "WalletCoreSwiftProtobuf",
            path: "Frameworks/WalletCoreSwiftProtobuf.xcframework"
        ),
    ]
)
