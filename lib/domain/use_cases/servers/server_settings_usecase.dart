import 'package:econoris_app/data/repositories/servers/server_settings_repository.dart';
import 'package:econoris_app/domain/models/servers/server_urls.dart';
import 'package:econoris_app/utils/server_url.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [ServerSettingsUsecase].
final serverSettingsUseCaseProvider = Provider<ServerSettingsUsecase>((ref) {
  return ServerSettingsUsecase(
    serverSettingsRepository: ref.read(serverSettingsRepositoryProvider),
  );
});

/// Use case of the choice of the servers the application talks to.
class ServerSettingsUsecase {
  ServerSettingsUsecase({required this.serverSettingsRepository});

  final ServerSettingsRepository serverSettingsRepository;

  /// Servers used by the requests.
  ServerUrls get currentServerUrls =>
      serverSettingsRepository.currentServerUrls;

  /// Servers used when the user chose none.
  ServerUrls get defaultServerUrls =>
      serverSettingsRepository.defaultServerUrls;

  /// Whether the user replaced the default servers with their own.
  bool get isUsingCustomServers =>
      serverSettingsRepository.isUsingCustomServers;

  /// Whether these typed addresses would change the servers in use.
  bool wouldChangeServers(String typedAuthUrl, String typedDataUrl) {
    return _toServerUrls(typedAuthUrl, typedDataUrl) != currentServerUrls;
  }

  /// Uses the servers typed by the user. The addresses must be valid (see [serverUrlError]).
  Future<void> useTypedServers(String typedAuthUrl, String typedDataUrl) {
    final ServerUrls serverUrls = _toServerUrls(typedAuthUrl, typedDataUrl);

    if (serverUrlError(serverUrls.authUrl) != null ||
        serverUrlError(serverUrls.dataUrl) != null) {
      throw ArgumentError('Invalid server address: $serverUrls');
    }

    return serverSettingsRepository.useServerUrls(serverUrls);
  }

  /// Uses the default servers again.
  Future<void> useDefaultServers() {
    return serverSettingsRepository.useServerUrls(defaultServerUrls);
  }

  ServerUrls _toServerUrls(String typedAuthUrl, String typedDataUrl) {
    return ServerUrls(
      authUrl: normalizeServerUrl(typedAuthUrl),
      dataUrl: normalizeServerUrl(typedDataUrl),
    );
  }
}
