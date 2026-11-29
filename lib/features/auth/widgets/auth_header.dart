import 'package:flutter/material.dart';

import '../../../core/theme/app_gradients.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../l10n/app_localizations.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.showBackButton = true,
    this.trailingAction,
  });

  final String title;
  final String subtitle;
  final bool showBackButton;
  final Widget? trailingAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final strings = AppLocalizations.of(context)!;
    final canGoBack =
        showBackButton && (ModalRoute.of(context)?.canPop ?? false);

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: AppGradients.authHero,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: SizedBox(
        width: double.infinity,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 20, 48),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 44,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      canGoBack
                          ? IconButton(
                              tooltip: MaterialLocalizations.of(
                                context,
                              ).backButtonTooltip,
                              onPressed: () => Navigator.maybePop(context),
                              icon: const Icon(Icons.arrow_back_rounded),
                              color: Colors.white,
                            )
                          : const SizedBox(width: 48),
                      if (trailingAction != null)
                        Flexible(child: trailingAction!)
                      else
                        const SizedBox(width: 48),
                    ],
                  ),
                ),
                AppLogo(
                  name: strings.appName,
                  foregroundColor: Colors.white,
                  markSize: 48,
                  brandMark: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.auto_stories_rounded,
                      color: theme.colorScheme.primary,
                      size: 27,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (subtitle.trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
