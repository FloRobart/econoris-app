class SharedPreferencesKeys {
  /* Theme */
  static const String themeMode = 'theme_mode';

  /* Servers chosen by the user, instead of the default ones */
  static const String customAuthUrl = 'custom_auth_url';
  static const String customDataUrl = 'custom_data_url';

  /* Auth */
  static const String userEmail = 'email';
  static const String loginToken = 'login_token';
  static const String jwtToken = 'jwt';

  /* User */
  static const String user = 'user';

  /* Operations */
  static const String operations = 'operations';

  /* Subscription */
  static const String subscriptions = 'subscription';

  /* Notification of the end of the month planned last by this device: one per financial month */
  static const String plannedMonthEndNotificationMonthStart =
      'planned_month_end_notification_month_start';
  static const String plannedMonthEndNotificationDate =
      'planned_month_end_notification_date';

  /* Day the user put off the invitation to enable the notifications, on the home screen */
  static const String notificationInvitationPutOffAt =
      'notification_invitation_put_off_at';
}
