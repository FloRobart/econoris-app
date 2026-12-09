import 'package:econoris_app/config/constantes.dart';
import 'package:econoris_app/config/shared_preferences_keys.dart';
import 'package:econoris_app/domain/models/servers/server_urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores on the device the servers chosen by the user.
class ServerSettingsRepositoryLocal {
  const ServerSettingsRepositoryLocal();

  /* Data that only makes sense for the server it comes from: the session, the account and its
     cached data. The JWT is removed by the logout. The theme is kept: it belongs to the device. */
  static const List<String> _serverBoundKeys = [
    SharedPreferencesKeys.loginToken,
    SharedPreferencesKeys.userEmail,
    SharedPreferencesKeys.user,
    SharedPreferencesKeys.operations,
    SharedPreferencesKeys.subscriptions,
    SharedPreferencesKeys.plannedMonthEndNotificationMonthStart,
    SharedPreferencesKeys.plannedMonthEndNotificationDate,
    Constantes.draftOperationAmountKey,
    Constantes.draftOperationLabelKey,
    Constantes.draftOperationDateKey,
    Constantes.draftOperationCategoryIdKey,
    Constantes.draftOperationIsExpenseKey,
    Constantes.draftSubscriptionAmountKey,
    Constantes.draftSubscriptionLabelKey,
    Constantes.draftSubscriptionDateKey,
    Constantes.draftSubscriptionCategoryIdKey,
    Constantes.draftSubscriptionIsExpenseKey,
  ];

  /// Returns the servers chosen by the user, or null when the default servers are used.
  Future<ServerUrls?> getCustomServerUrls() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final authUrl = sharedPreferences.getString(
      SharedPreferencesKeys.customAuthUrl,
    );
    final dataUrl = sharedPreferences.getString(
      SharedPreferencesKeys.customDataUrl,
    );

    /* Both are always saved together: one without the other is a broken state */
    if (authUrl == null || dataUrl == null) {
      return null;
    }

    return ServerUrls(authUrl: authUrl, dataUrl: dataUrl);
  }

  /// Saves the servers chosen by the user.
  Future<void> saveCustomServerUrls(ServerUrls serverUrls) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(
      SharedPreferencesKeys.customAuthUrl,
      serverUrls.authUrl,
    );
    await sharedPreferences.setString(
      SharedPreferencesKeys.customDataUrl,
      serverUrls.dataUrl,
    );
  }

  /// Forgets the servers chosen by the user: the default servers are used again.
  Future<void> deleteCustomServerUrls() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.remove(SharedPreferencesKeys.customAuthUrl);
    await sharedPreferences.remove(SharedPreferencesKeys.customDataUrl);
  }

  /// Removes the data that comes from the previous server, before using another one.
  Future<void> deleteServerBoundData() async {
    final sharedPreferences = await SharedPreferences.getInstance();

    for (final key in _serverBoundKeys) {
      await sharedPreferences.remove(key);
    }
  }
}
