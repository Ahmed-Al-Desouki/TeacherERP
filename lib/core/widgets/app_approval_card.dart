import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_semantic_colors.dart';
import 'app_button.dart';
import 'app_card.dart';
import 'app_avatar.dart';
import 'status_badge.dart';

class AppApprovalCard extends StatelessWidget {
  const AppApprovalCard({
    super.key,
    required this.itemKey,
    required this.title,
    required this.subtitle,
    required this.timestamp,
    required this.statusLabel,
    required this.statusTone,
    required this.approveLabel,
    required this.rejectLabel,
    required this.onApprove,
    required this.onReject,
    this.mediaPreview,
    this.avatar,
    this.avatarImageUrl,
    this.avatarDisplayName,
    this.onSwipe = false,
    this.isBusy = false,
    this.confirmSwipeDismiss,
    this.onSwipeApprove,
    this.onSwipeReject,
  });

  final Key itemKey;
  final String title;
  final String subtitle;
  final String timestamp;
  final String statusLabel;
  final StatusBadgeTone statusTone;
  final String approveLabel;
  final String rejectLabel;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final Widget? mediaPreview;
  final Widget? avatar;
  final String? avatarImageUrl;
  final String? avatarDisplayName;
  final bool onSwipe;
  final bool isBusy;
  final Future<bool> Function(DismissDirection direction)?
  confirmSwipeDismiss;
  final VoidCallback? onSwipeApprove;
  final VoidCallback? onSwipeReject;

  @override
  Widget build(BuildContext context) {
    final card = AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (avatarImageUrl != null || avatarDisplayName != null)
                AppAvatar(
                  semanticLabel: title,
                  imageUrl: avatarImageUrl,
                  displayName: avatarDisplayName ?? title,
                  size: 44,
                )
              else
                CircleAvatar(
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.primaryContainer,
                  child:
                      avatar ??
                      Icon(
                        Icons.person_outline,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              StatusBadge(label: statusLabel, tone: statusTone),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            timestamp,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          if (mediaPreview != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(height: 140, child: mediaPreview),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: approveLabel,
                  icon: Icons.check,
                  variant: AppButtonVariant.success,
                  isLoading: isBusy,
                  onPressed: isBusy ? null : () {
                    HapticFeedback.selectionClick();
                    onApprove();
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton(
                  label: rejectLabel,
                  icon: Icons.close,
                  variant: AppButtonVariant.destructive,
                  isLoading: isBusy,
                  onPressed: isBusy ? null : () {
                    HapticFeedback.selectionClick();
                    onReject();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (!onSwipe) return card;
    final semantic = Theme.of(context).extension<AppSemanticColors>()!;
    return Dismissible(
      key: itemKey,
      direction: DismissDirection.horizontal,
      background: _SwipeActionBackground(
        label: approveLabel,
        icon: Icons.check_circle_outline,
        color: semantic.success,
        alignment: AlignmentDirectional.centerStart,
      ),
      secondaryBackground: _SwipeActionBackground(
        label: rejectLabel,
        icon: Icons.cancel_outlined,
        color: Theme.of(context).colorScheme.error,
        alignment: AlignmentDirectional.centerEnd,
      ),
      confirmDismiss: (direction) async => isBusy
          ? false
          : confirmSwipeDismiss == null
          ? true
          : confirmSwipeDismiss!(direction),
      onDismissed: (direction) {
        HapticFeedback.selectionClick();
        if (direction == DismissDirection.startToEnd) {
          (onSwipeApprove ?? onApprove)();
        } else {
          (onSwipeReject ?? onReject)();
        }
      },
      child: card,
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.label,
    required this.icon,
    required this.color,
    required this.alignment,
  });

  final String label;
  final IconData icon;
  final Color color;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) => Container(
    alignment: alignment,
    padding: const EdgeInsetsDirectional.symmetric(horizontal: 24),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: color)),
      ],
    ),
  );
}
