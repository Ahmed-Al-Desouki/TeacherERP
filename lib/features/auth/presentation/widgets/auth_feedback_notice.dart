import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthFeedbackNotice extends StatefulWidget {
  const AuthFeedbackNotice({
    super.key,
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  State<AuthFeedbackNotice> createState() => _AuthFeedbackNoticeState();
}

class _AuthFeedbackNoticeState extends State<AuthFeedbackNotice> {
  bool _dismissed = false;

  @override
  void didUpdateWidget(covariant AuthFeedbackNotice oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.title != widget.title ||
        oldWidget.message != widget.message) {
      _dismissed = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_dismissed) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Dismissible(
      key: ValueKey('${widget.title}:${widget.message}'),
      direction: DismissDirection.horizontal,
      movementDuration: reduceMotion
          ? Duration.zero
          : const Duration(milliseconds: 180),
      background: _DismissBackground(
        color: scheme.error,
        alignment: AlignmentDirectional.centerEnd,
      ),
      secondaryBackground: _DismissBackground(
        color: scheme.error,
        alignment: AlignmentDirectional.centerStart,
      ),
      onDismissed: (_) {
        unawaited(HapticFeedback.selectionClick());
        setState(() => _dismissed = true);
      },
      child: Semantics(
        liveRegion: true,
        container: true,
        child: AnimatedSize(
          duration: reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          alignment: AlignmentDirectional.topCenter,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsetsDirectional.all(12),
            decoration: BoxDecoration(
              color: Color.alphaBlend(
                scheme.error.withValues(
                  alpha: theme.brightness == Brightness.dark ? 0.16 : 0.055,
                ),
                scheme.surface,
              ),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: scheme.error.withValues(alpha: 0.24)),
              boxShadow: [
                BoxShadow(
                  color: scheme.error.withValues(alpha: 0.045),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.error.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      Icons.error_outline_rounded,
                      color: scheme.error,
                      size: 21,
                    ),
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(top: 1),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: scheme.error,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          widget.message,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DismissBackground extends StatelessWidget {
  const _DismissBackground({required this.color, required this.alignment});

  final Color color;
  final AlignmentDirectional alignment;

  @override
  Widget build(BuildContext context) => Container(
    alignment: alignment,
    padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Icon(Icons.close_rounded, color: color),
  );
}
