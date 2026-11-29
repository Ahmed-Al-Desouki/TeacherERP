import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/session_manager.dart';
import '../../../../l10n/app_localizations.dart';

class OnboardingLogoutAction extends StatefulWidget {
  const OnboardingLogoutAction({super.key});

  @override
  State<OnboardingLogoutAction> createState() => _OnboardingLogoutActionState();
}

class OnboardingLogoutScaffold extends StatelessWidget {
  const OnboardingLogoutScaffold({super.key, required this.body});

  final Widget body;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: const BackButton(),
      actions: const [OnboardingLogoutAction()],
    ),
    body: body,
  );
}

class _OnboardingLogoutActionState extends State<OnboardingLogoutAction> {
  bool _busy = false;

  Future<void> _logout() async {
    if (_busy) return;
    setState(() => _busy = true);
    await getIt<SessionManager>().clearSession();
    if (mounted) context.go(AppRouter.kLogin);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return TextButton.icon(
      onPressed: _busy ? null : _logout,
      style: TextButton.styleFrom(foregroundColor: Colors.white),
      icon: _busy
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.logout_rounded, size: 18),
      label: Text(strings.authLogout),
    );
  }
}
