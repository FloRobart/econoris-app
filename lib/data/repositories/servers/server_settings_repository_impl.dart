import 'package:econoris_app/config/app_config.dart';
import 'package:econoris_app/data/repositories/servers/server_settings_repository.dart';
import 'package:econoris_app/data/repositories/servers/server_settings_repository_local.dart';
import 'package:econoris_app/data/repositories/users/user_repository.dart';
import 'package:econoris_app/domain/models/servers/server_urls.dart';

class ServerSettingsRepositoryImpl implements ServerSettingsRepository {
  const ServerSettingsRepositoryImpl({
    required this.local,
    required this.userRepository,
  });

  final ServerSettingsRepositoryLocal local;
  final UserRepository userRepository;

  @override
  ServerUrls get currentServerUrls => AppConfig.serverUrls;

  @override
  ServerUrls get defaultServerUrls => AppConfig.defaultServerUrls;

  @override
  bool get isUsingCustomServers => AppConfig.isUsingCustomServers;

  @override
  Future<void> useServerUrls(ServerUrls serverUrls) async {
    if (serverUrls == currentServerUrls) {
      return;
    }

    /* The cached data belongs to the previous server: the new one does not know it */
    await local.deleteServerBoundData();

    /* Only the choice of the user is stored: if whoever builds the application changes the
       default servers, a user who never chose any follows them */
    if (serverUrls == defaultServerUrls) {
      await local.deleteCustomServerUrls();
    } else {
      await local.saveCustomServerUrls(serverUrls);
    }

    AppConfig.useServerUrls(serverUrls);

    /* Last: the logout sends the user back to the login screen, which must already talk to
       the new servers. The session of the previous server is useless on the new one. */
    await userRepository.logout();
  }
}
