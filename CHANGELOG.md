## 1.4.2

- Fix iOS SPM build on Xcode 16 by using the prebuilt WindowsAzureMessaging xcframework instead of Azure's broken source package

## 1.4.1

- Add Swift Package Manager support for iOS (WindowsAzureMessaging via Azure/azure-notificationhubs-ios)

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
