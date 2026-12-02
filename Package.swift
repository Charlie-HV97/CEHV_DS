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
            url: "https://github.com/Charlie-HV97/CEHV_DS/releases/download/v1.0.3/CEHV_DS.xcframework.zip",
            checksum: "76762c2df1475811a1f8062f9b543b7d31ce250d76d58df2e01a0c220a61ca56"
        )
    ]
)
