import 'package:econoris_app/data/repositories/servers/server_settings_repository_impl.dart';
import 'package:econoris_app/data/repositories/servers/server_settings_repository_local.dart';
import 'package:econoris_app/data/repositories/users/user_repository.dart';
import 'package:econoris_app/domain/models/servers/server_urls.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [ServerSettingsRepository].
final serverSettingsRepositoryProvider = Provider<ServerSettingsRepository>((
  ref,
) {
  return ServerSettingsRepositoryImpl(
    local: const ServerSettingsRepositoryLocal(),
    userRepository: ref.read(userRepositoryProvider),
  );
});

/// Repository interface for the servers the application talks to.
abstract class ServerSettingsRepository {
  /// Servers used by the requests.
  ServerUrls get currentServerUrls;

  /// Servers chosen by whoever builds or deploys the application.
  ServerUrls get defaultServerUrls;

  /// Whether the user replaced the default servers with their own.
  bool get isUsingCustomServers;

  /// Sends the next requests to these servers, and remembers them on the device.
  /// The user is logged out and the data of the previous server is removed.
  Future<void> useServerUrls(ServerUrls serverUrls);
}
