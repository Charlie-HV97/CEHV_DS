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
            url: "https://github.com/Charlie-HV97/CEHV_DS/releases/download/v1.0.0/CEHV_DS.xcframework.zip",
            checksum: "2b40a33a85b74608cde4e87e2fba4d95638ca3a09b8ff1276dea6b52fce666c3"
        )
    ]
)
