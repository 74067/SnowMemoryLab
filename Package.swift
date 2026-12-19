
 // swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SnowMemoryLab",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "SnowMemoryLab",
            targets: ["SnowMemoryLab"]
        )
    ],
    targets: [
        .target(
            name: "SnowMemoryLab",
            path: "Sources"
        )
    ]
)
