/// Whether the user allows this browser to show the notifications of the application.
enum BrowserNotificationPermission {
  /// The user has not answered yet: the browser can ask.
  notAsked,

  /// The user refused: only the settings of the browser can allow the notifications again.
  denied,

  granted,
}
