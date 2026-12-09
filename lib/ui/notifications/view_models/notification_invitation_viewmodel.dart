import 'package:econoris_app/config/shared_preferences_keys.dart';
import 'package:econoris_app/domain/models/notifications/notification_availability.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_availability_viewmodel.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_settings_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provides whether the home screen invites the user to enable the notifications.
final notificationInvitationViewModelProvider =
    AsyncNotifierProvider<NotificationInvitationViewModel, bool>(
      NotificationInvitationViewModel.new,
    );

/// ViewModel of the invitation to enable the notifications: shown while this device could show
/// the chosen notifications but does not, unless the user put it off recently.
class NotificationInvitationViewModel extends AsyncNotifier<bool> {
  /* Once put off, the invitation comes back after this delay */
  static const Duration _putOffDuration = Duration(days: 30);

  @override
  Future<bool> build() async {
    final availability = await ref.watch(
      notificationAvailabilityViewModelProvider.future,
    );
    if (availability != NotificationAvailability.disabled) {
      return false;
    }

    final settings = await ref.watch(
      notificationSettingsViewModelProvider.future,
    );
    final hasEnabledNotifications =
        settings != null &&
        (settings.remindersEnabled || settings.monthEndEnabled);
    if (!hasEnabledNotifications) {
      return false;
    }

    return !await _isPutOff();
  }

  /// Hides the invitation for a while.
  Future<void> putOff() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(
      SharedPreferencesKeys.notificationInvitationPutOffAt,
      DateTime.now().toIso8601String(),
    );

    if (ref.mounted) {
      state = const AsyncData(false);
    }
  }

  Future<bool> _isPutOff() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final putOffAt = sharedPreferences.getString(
      SharedPreferencesKeys.notificationInvitationPutOffAt,
    );
    if (putOffAt == null) {
      return false;
    }

    final invitationComesBackAt = DateTime.parse(putOffAt).add(_putOffDuration);

    return DateTime.now().isBefore(invitationComesBackAt);
  }
}
