// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MKLoRaWANAESwift",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "MKLoRaWANAESwiftSDK",
            targets: ["MKLoRaWANAESwiftSDK"]
        ),
        .library(
            name: "MKLoRaWANAESwift",
            targets: ["MKLoRaWANAESwift"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/SnapKit/SnapKit.git", .upToNextMajor(from: "5.6.0")),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseSwiftModule.git", from: "1.1.2"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKSwiftCustomUI.git", from: "1.0.9"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKSwiftBleModule.git", from: "1.1.3"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKLoRaSwiftCommonModule.git", from: "1.0.2"),
        .package(url: "https://github.com/hackiftekhar/IQKeyboardManager.git", from: "6.5.9"),
    ],
    targets: [
        .target(
            name: "MKLoRaWANAESwift",
            dependencies: [
                "MKLoRaWANAESwiftSDK",
                .product(name: "SnapKit", package: "SnapKit"),
                .product(name: "MKBaseSwiftModule", package: "MKBaseSwiftModule"),
                .product(name: "MKSwiftCustomUI", package: "MKSwiftCustomUI"),
                .product(name: "MKSwiftBleModule", package: "MKSwiftBleModule"),
                .product(name: "MKLoRaSwiftCommonModule", package: "MKLoRaSwiftCommonModule"),
                .product(name: "IQKeyboardManagerSwift", package: "IQKeyboardManager"),
            ],
            path: "Sources/MKLoRaWANAESwift",
            exclude: ["SDK"],
            resources: [
                .process("Assets")
            ],
            swiftSettings: [
                .define("DEBUG", .when(configuration: .debug))
            ],
            linkerSettings: [
                .linkedLibrary("sqlite3"),
                .linkedFramework("Foundation"),
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth")
            ]
        ),
        .target(
            name: "MKLoRaWANAESwiftSDK",
            dependencies: [
                .product(name: "MKSwiftBleModule", package: "MKSwiftBleModule"),
            ],
            path: "Sources/MKLoRaWANAESwift/SDK",
            swiftSettings: [
                .define("DEBUG", .when(configuration: .debug))
            ],
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("CoreBluetooth")
            ]
        ),
    ],
    swiftLanguageModes: [.v5]
)
