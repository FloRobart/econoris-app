import 'package:econoris_app/config/app_config.dart';
import 'package:econoris_app/routing/routes.dart';
import 'package:econoris_app/ui/core/ui/widgets/card_container.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Section of the profile that shows the servers in use and opens the servers screen.
/// Not shown on the web: there, whoever deploys the application chooses the servers.
class ServerSection extends StatelessWidget {
  const ServerSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final serversDescription = AppConfig.isUsingCustomServers
        ? 'Serveurs personnalisés'
        : 'Serveurs par défaut';

    return CardContainer(
      child: Row(
        children: [
          Icon(Icons.dns_outlined, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Serveurs', style: theme.textTheme.titleMedium),
                Text(serversDescription, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          TextButton(
            onPressed: () => context.push(AppRoutes.servers),
            child: const Text('Modifier'),
          ),
        ],
      ),
    );
  }
}
