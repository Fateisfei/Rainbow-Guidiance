// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "RainbowGuardiansCore",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "RainbowGuardiansCore",
            targets: ["RainbowGuardiansCore"]
        )
    ],
    targets: [
        .target(
            name: "RainbowGuardiansCore",
            path: "RainbowGuardians/Models"
        ),
        .testTarget(
            name: "RainbowGuardiansCoreTests",
            dependencies: ["RainbowGuardiansCore"],
            path: "Tests/RainbowGuardiansCoreTests"
        )
    ]
)
