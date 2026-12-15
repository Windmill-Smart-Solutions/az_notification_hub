// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "az_notification_hub",
    platforms: [
        .iOS("13.0"),
    ],
    products: [
        // If the plugin name contains "_", replace with "-" for the library name.
        .library(name: "az-notification-hub", type: .static, targets: ["az_notification_hub"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
    ],
    targets: [
        // Azure's Swift package does not compile (https://github.com/Azure/azure-notificationhubs-ios/issues/150)
        // and its release zip links the macOS slice into a build machine's DerivedData, which Xcode 27
        // refuses to extract, so the xcframework is bundled here.
        .binaryTarget(
            name: "WindowsAzureMessaging",
            path: "Frameworks/WindowsAzureMessaging.xcframework"
        ),
        .target(
            name: "az_notification_hub",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "WindowsAzureMessaging",
            ]
        )
    ]
)
