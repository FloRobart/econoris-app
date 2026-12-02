import 'package:econoris_app/ui/servers/widgets/server_settings_form.dart';
import 'package:flutter/material.dart';

/// Screen where a user can replace the default servers with their own, for example a
/// self-hosted Econoris. Opened from the login screen and from the profile screen.
class ServerSettingsScreen extends StatelessWidget {
  const ServerSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Serveurs')),
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Econoris est un logiciel libre : vous pouvez utiliser vos propres serveurs '
                      'au lieu des serveurs par défaut. Sans serveur personnel, il n\'y a rien '
                      'à modifier ici.',
                      style: theme.textTheme.bodyMedium,
                    ),

                    const SizedBox(height: 16),

                    const ServerSettingsForm(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
