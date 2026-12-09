import 'package:econoris_app/data/services/auth/auth_manager.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:econoris_app/domain/use_cases/notifications/notification_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the notification settings of the user, null while no user is logged in.
final notificationSettingsViewModelProvider =
    AsyncNotifierProvider<NotificationSettingsViewModel, NotificationSettings?>(
      NotificationSettingsViewModel.new,
    );

/// ViewModel of the notification settings, shared by every screen.
class NotificationSettingsViewModel
    extends AsyncNotifier<NotificationSettings?> {
  @override
  Future<NotificationSettings?> build() async {
    final authStatus = ref.watch(authNotifierProvider);
    if (authStatus != AuthStatus.authenticated) {
      return null;
    }

    return ref.read(notificationUseCaseProvider).getNotificationSettings();
  }

  /// Saves the settings. When the server refuses them, the previous ones stay.
  Future<void> save(NotificationSettings settings) async {
    final savedSettings = await ref
        .read(notificationUseCaseProvider)
        .updateNotificationSettings(settings);

    if (!ref.mounted) return;
    state = AsyncData(savedSettings);
  }

  /// Loads the settings again, for instance after a network failure.
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(notificationUseCaseProvider).getNotificationSettings(),
    );
  }
}
