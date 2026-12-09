/// Whether this device can show the notifications of the user.
enum NotificationAvailability {
  /// This device cannot show notifications: this version of the application, or this browser,
  /// does not support them.
  unsupported,

  /// The user refused the notifications in the settings of the browser: only these settings
  /// can allow them again.
  blocked,

  /// The notifications are not enabled on this device yet: the user can enable them in the application.
  disabled,

  /// This device shows the notifications of the user.
  enabled,
}
