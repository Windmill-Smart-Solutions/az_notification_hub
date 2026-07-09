// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "az_notification_hub",
    platforms: [
        .iOS("12.0"),
    ],
    products: [
        .library(name: "az-notification-hub", targets: ["az_notification_hub"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        // Azure's SPM source package is broken on Xcode 16 (missing ANHAsync.h).
        // Use the official prebuilt xcframework instead.
        .binaryTarget(
            name: "WindowsAzureMessaging",
            path: "Frameworks/WindowsAzureMessaging.xcframework"
        ),
        .target(
            name: "az_notification_hub",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "WindowsAzureMessaging"
            ]
        )
    ]
)
