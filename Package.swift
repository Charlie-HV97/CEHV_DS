// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "CEHV_DS",
    platforms: [
        .iOS(.v18),
        .macOS(.v15),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "CEHV_DS",
            targets: ["CEHV_DS"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "CEHV_DS",
            url: "https://github.com/charlieherbozo/CEHV_DS/releases/download/v1.0.0/CEHV_DS.xcframework.zip",
            checksum: "0d3eb565015f4a59a91d7c26d5b1421ff9583fee05dda9090f541c7b1d68a5cf"
        )
    ]
)
