import 'package:econoris_app/routing/routes.dart';
import 'package:econoris_app/ui/auth/widgets/auth_base.dart';
import 'package:econoris_app/ui/auth/login/widgets/login_body.dart';
import 'package:econoris_app/ui/auth/login/widgets/login_header.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Écran d'authentification affichant le formulaire de connexion et d'inscription.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthBase(
      body: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const LoginHeader(),
          const SizedBox(height: 28),
          const LoginBody(),

          /* Discreet on purpose: most users keep the default servers. Not on the web, where
             whoever deploys the application chooses the servers with the .env file. */
          if (!kIsWeb) ...[
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.push(AppRoutes.servers),
              child: const Text('Serveur personnalisé'),
            ),
          ],
        ],
      ),
    );
  }
}
