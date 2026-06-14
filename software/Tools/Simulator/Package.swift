// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Simulator",
    dependencies: [
        .package(path: "../../Packages/CircleApp")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .executableTarget(
            name: "Simulator",
            dependencies: [
                .product(name: "CircleApp", package: "CircleApp")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)
