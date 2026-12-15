/// An error the hub returned when saving the device installation.
class InstallationSaveError implements Exception {
  /// The Android exception class or the iOS error domain.
  final String type;

  /// The HTTP status on Android, the error code on iOS.
  final int? code;

  /// The response body on Android, the error description on iOS.
  final String message;

  /// Creates an [InstallationSaveError].
  const InstallationSaveError({
    required this.type,
    required this.message,
    this.code,
  });

  /// Reads the error the native side sent over the method channel.
  factory InstallationSaveError.fromMap(Map<Object?, Object?> map) =>
      InstallationSaveError(
        type: map['type'] as String? ?? '',
        code: map['code'] as int?,
        message: map['message'] as String? ?? '',
      );

  @override
  String toString() => 'InstallationSaveError($type, $code): $message';
}
