import 'package:az_notification_hub/az_notification_hub.dart';
import 'package:az_notification_hub/az_notification_hub_method_channel.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a native save failure reaches onInstallationSaveFailed', () async {
    final platform = MethodChannelAzureNotificationHub();
    final errors = <InstallationSaveError>[];
    final subscription = AzureNotificationHub.instance.onInstallationSaveFailed
        .listen(errors.add);

    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
      platform.methodChannel.name,
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('AzNotificationHub.onInstallationSaveFailed', {
          'type':
              'com.microsoft.windowsazure.messaging.notificationhubs.AuthorizationException',
          'code': 401,
          'message': 'MissingToken',
        }),
      ),
      (_) {},
    );
    await subscription.cancel();

    expect(errors.single.code, 401);
    expect(errors.single.message, 'MissingToken');
    expect(errors.single.type, endsWith('AuthorizationException'));
  });

  test('a network failure has no code', () {
    final error = InstallationSaveError.fromMap(
      {'type': 'NSURLErrorDomain', 'message': 'offline'},
    );

    expect(error.code, isNull);
    expect(error.toString(),
        'InstallationSaveError(NSURLErrorDomain, null): offline');
  });
}
