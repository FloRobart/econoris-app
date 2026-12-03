import 'package:econoris_app/data/services/auth/auth_manager.dart';
import 'package:econoris_app/domain/models/servers/server_urls.dart';
import 'package:econoris_app/domain/use_cases/servers/server_settings_usecase.dart';
import 'package:econoris_app/utils/server_url.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the ViewModel of the servers screen.
final serverSettingsViewModelProvider = Provider<ServerSettingsViewmodel>((
  ref,
) {
  return ServerSettingsViewmodel(
    useCase: ref.read(serverSettingsUseCaseProvider),
    authManager: ref.read(authNotifierProvider.notifier),
  );
});

/// ViewModel of the servers screen.
class ServerSettingsViewmodel {
  ServerSettingsViewmodel({required this.useCase, required this.authManager});

  final ServerSettingsUsecase useCase;
  final AuthManager authManager;

  /* Getters */
  ServerUrls get currentServerUrls => useCase.currentServerUrls;
  ServerUrls get defaultServerUrls => useCase.defaultServerUrls;
  bool get isUsingCustomServers => useCase.isUsingCustomServers;

  /// Whether saving these addresses logs the user out: only when they are logged in and the
  /// servers change.
  bool wouldLogOut(String typedAuthUrl, String typedDataUrl) {
    return authManager.isAuthenticated &&
        useCase.wouldChangeServers(typedAuthUrl, typedDataUrl);
  }

  /// Whether going back to the default servers logs the user out.
  bool get wouldLogOutWithDefaultServers {
    return authManager.isAuthenticated && isUsingCustomServers;
  }

  /// Message shown under a field, or null when the address is valid.
  String? validateServerUrl(String? typedUrl) {
    return serverUrlError(typedUrl ?? '');
  }

  /// Uses the servers typed by the user.
  Future<void> saveServers(String typedAuthUrl, String typedDataUrl) {
    return useCase.useTypedServers(typedAuthUrl, typedDataUrl);
  }

  /// Uses the default servers again.
  Future<void> restoreDefaultServers() {
    return useCase.useDefaultServers();
  }
}
