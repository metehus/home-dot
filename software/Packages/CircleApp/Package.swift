// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "CircleApp",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "CircleApp",
            targets: ["CircleApp"]
        ),
        .library(
            name: "SwiftLV",
            targets: ["SwiftLV"]
        ),
        .library(
            name: "CLVGL",
            targets: ["CLVGL"]
        ),
        .library(
            name: "Bridging",
            targets: ["CircleApp"]
        )
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "CLVGL",
            path: "Sources/CLVGL",
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath(".")
            ]
        ),
        .target(
            name: "SwiftLV",
            dependencies: ["CLVGL"],
            path: "Sources/SwiftLV",
            swiftSettings: [
                .enableExperimentalFeature("Embedded"),
                .unsafeFlags(["-wmo"]),
            ]
        ),
        .target(
            name: "CircleApp",
            dependencies: ["CLVGL", "SwiftLV"],
            swiftSettings: [
                .enableExperimentalFeature("Embedded"),
                .unsafeFlags(["-wmo"]),
            ]
        ),
    ],
    swiftLanguageModes: [.v6],
)
