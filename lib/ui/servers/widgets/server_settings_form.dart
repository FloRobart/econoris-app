import 'package:econoris_app/routing/routes.dart';
import 'package:econoris_app/ui/core/ui/widgets/card_container.dart';
import 'package:econoris_app/ui/servers/view_models/server_settings_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Form of the two server addresses: the authentication API and the Econoris API.
class ServerSettingsForm extends ConsumerStatefulWidget {
  const ServerSettingsForm({super.key});

  @override
  ConsumerState<ServerSettingsForm> createState() => _ServerSettingsFormState();
}

class _ServerSettingsFormState extends ConsumerState<ServerSettingsForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _authUrlController;
  late final TextEditingController _dataUrlController;
  bool _isSaving = false;

  ServerSettingsViewmodel get _viewModel =>
      ref.read(serverSettingsViewModelProvider);

  @override
  void initState() {
    super.initState();

    final currentServerUrls = _viewModel.currentServerUrls;
    _authUrlController = TextEditingController(text: currentServerUrls.authUrl);
    _dataUrlController = TextEditingController(text: currentServerUrls.dataUrl);
  }

  @override
  void dispose() {
    _authUrlController.dispose();
    _dataUrlController.dispose();
    super.dispose();
  }

  /// Saves the typed servers, after the confirmation of the user when it logs them out.
  Future<void> _saveTypedServers() async {
    FocusManager.instance.primaryFocus?.unfocus();

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final typedAuthUrl = _authUrlController.text;
    final typedDataUrl = _dataUrlController.text;

    if (_viewModel.wouldLogOut(typedAuthUrl, typedDataUrl) &&
        !await _confirmLogout()) {
      return;
    }

    await _runServerChange(
      () => _viewModel.saveServers(typedAuthUrl, typedDataUrl),
      successMessage: 'Serveurs enregistrés',
    );
  }

  /// Goes back to the default servers, after the confirmation of the user when it logs them out.
  Future<void> _restoreDefaultServers() async {
    if (_viewModel.wouldLogOutWithDefaultServers && !await _confirmLogout()) {
      return;
    }

    await _runServerChange(
      _viewModel.restoreDefaultServers,
      successMessage: 'Serveurs par défaut rétablis',
    );
  }

  /// Runs the change of servers, then leaves the screen.
  ///
  /// When the user was logged in, the change logs them out, and the router already sends them
  /// back to the login screen: this screen is then closed.
  Future<void> _runServerChange(
    Future<void> Function() changeServers, {
    required String successMessage,
  }) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    setState(() {
      _isSaving = true;
    });

    try {
      await changeServers();
    } catch (error) {
      debugPrint('ServerSettingsForm: changing the servers failed: $error');
      scaffoldMessenger.showSnackBar(
        const SnackBar(
          content: Text('Impossible d\'enregistrer les serveurs. Réessayez.'),
        ),
      );

      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
      return;
    }

    scaffoldMessenger.showSnackBar(SnackBar(content: Text(successMessage)));

    if (!mounted) {
      return;
    }

    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.login);
    }
  }

  /// Asks the user to confirm a change of servers that logs them out.
  Future<bool> _confirmLogout() async {
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Changer de serveurs ?'),
        content: const Text(
          'Votre compte et vos données sont sur les serveurs actuels : vous serez déconnecté, '
          'et il faudra vous connecter avec un compte des nouveaux serveurs.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Changer et se déconnecter'),
          ),
        ],
      ),
    );

    return isConfirmed ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final defaultServerUrls = _viewModel.defaultServerUrls;

    return CardContainer(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /* Authentication API */
            TextFormField(
              controller: _authUrlController,
              enabled: !_isSaving,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.next,
              autocorrect: false,
              validator: _viewModel.validateServerUrl,
              decoration: InputDecoration(
                labelText: 'API d\'authentification (FlorAccess)',
                helperText: 'Par défaut : ${defaultServerUrls.authUrl}',
                prefixIcon: const Icon(Icons.lock_outline),
                border: const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            /* Econoris API */
            TextFormField(
              controller: _dataUrlController,
              enabled: !_isSaving,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.done,
              autocorrect: false,
              validator: _viewModel.validateServerUrl,
              onFieldSubmitted: _isSaving ? null : (_) => _saveTypedServers(),
              decoration: InputDecoration(
                labelText: 'API Econoris',
                helperText: 'Par défaut : ${defaultServerUrls.dataUrl}',
                prefixIcon: const Icon(Icons.dns_outlined),
                border: const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            /* Save button */
            ElevatedButton(
              onPressed: _isSaving ? null : _saveTypedServers,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              child: _isSaving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : const Text('Enregistrer'),
            ),

            const SizedBox(height: 8),

            /* Back to the default servers */
            TextButton(
              onPressed: _isSaving || !_viewModel.isUsingCustomServers
                  ? null
                  : _restoreDefaultServers,
              child: const Text('Revenir aux serveurs par défaut'),
            ),

            const SizedBox(height: 8),

            Text(
              'Seules les adresses en https:// sont acceptées : vos données financières '
              'ne circulent jamais en clair.',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
