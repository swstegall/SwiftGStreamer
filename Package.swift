// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SwiftGStreamer",
    products: [
        .library(name: "SwiftGStreamer", targets: ["SwiftGStreamer"])
    ],
    targets: [
        .target(
            name: "SwiftGStreamer",
            dependencies: ["CGStreamer"]
        ),
        .systemLibrary(
            name: "CGStreamer",
            pkgConfig: "gstreamer-1.0",
            providers: [
                .brew(["gstreamer", "gst-plugins-base"]),
                .apt(["libgstreamer1.0-dev", "libgstreamer-plugins-base1.0-dev"])
            ]
        )
    ]
)

