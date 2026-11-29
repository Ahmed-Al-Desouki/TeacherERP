import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../widgets/auth_header.dart';
import '../../widgets/auth_footer.dart';

class AuthPageShell extends StatelessWidget {
  const AuthPageShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.overlapWidget,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final Widget? overlapWidget;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasOverlapWidget = overlapWidget != null;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthHeader(title: title, subtitle: subtitle),
            Transform.translate(
              offset: const Offset(0, -24),
              child: Center(
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: AppBreakpoints.mobilePagePadding,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppBreakpoints.formMaxWidth,
                    ),
                    child: Stack(
                      alignment: AlignmentDirectional.topCenter,
                      clipBehavior: Clip.none,
                      children: [
                        Card(
                          elevation: 3,
                          shadowColor: Colors.black.withValues(alpha: 0.08),
                          margin: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: theme.colorScheme.outlineVariant,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                              20,
                              hasOverlapWidget ? 72 : 22,
                              20,
                              22,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [child],
                            ),
                          ),
                        ),
                        if (overlapWidget != null)
                          PositionedDirectional(
                            top: -16,
                            child: overlapWidget!,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppBreakpoints.formMaxWidth,
                  ),
                  child: const AuthFooter(),
                ),
              ),
            ),
            SizedBox(height: MediaQuery.paddingOf(context).bottom + 20),
          ],
        ),
      ),
    );
  }
}
