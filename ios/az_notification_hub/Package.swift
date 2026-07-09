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
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/Azure/azure-notificationhubs-ios", from: "3.1.0")
    ],
    targets: [
        .target(
            name: "az_notification_hub",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "WindowsAzureMessaging", package: "azure-notificationhubs-ios")
            ]
        )
    ]
)
