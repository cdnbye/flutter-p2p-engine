// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "flutter_p2p_engine",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [
        .library(name: "flutter-p2p-engine", targets: ["flutter_p2p_engine"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/swarm-cloud/SwarmCloudKit.git", branch: "main")
    ],
    targets: [
        .target(
            name: "flutter_p2p_engine",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "SwarmCloudKit", package: "SwarmCloudKit")
            ]
        )
    ]
)
