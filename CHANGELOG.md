## 2.1.0+windmill.1

Windmill fork of [PeterStaev/az_notification_hub](https://github.com/PeterStaev/az_notification_hub), aligned with upstream 2.1.0 (239a7e9).

- Bundle the prebuilt WindowsAzureMessaging 3.1.5 xcframework: Azure's release zip links its macOS slice into a build machine's DerivedData, which Xcode 27 refuses to extract, and Azure's Swift package does not compile
- Add `onInstallationSaveFailed` with the error the hub returned when saving the installation

## 2.1.0

- Add support for UIScene

## 2.0.0

- Add Swift Package Manager support

## 1.4.0

- Add ability to initialize the hub connection during runtime
- Add ability to get initial (cold start) notification on iOS

## 1.3.0

- Add user id management

## 1.2.0

- Add `getInstallationId()` and `getPushChannel()` methods

## 1.1.3

- Fix serialization limit error for Android

## 1.1.2

- Fix background message callback not getting fired on Android 11 or lower

## 1.1.1

- Fix podspec naming

## 1.1.0

- Fix issue with `onMessageOpenedApp` not getting triggered by notification, if the app has been terminated.

## 1.0.0

- Initial Relase
