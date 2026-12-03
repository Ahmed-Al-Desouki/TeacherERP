import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import '../../domain/notification_models.dart';

enum _NotificationCardAction { share }

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.item,
    required this.busy,
    required this.onOpen,
    required this.onShare,
    required this.shareLabel,
    required this.unreadLabel,
  });
  final NotificationItem item;
  final bool busy;
  final VoidCallback onOpen, onShare;
  final String shareLabel, unreadLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    return AppCard(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: busy ? null : onOpen,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: item.isRead
                      ? theme.colorScheme.surfaceContainerHighest
                      : theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  item.canShare
                      ? Icons.attach_file_rounded
                      : Icons.notifications_active_outlined,
                  color: item.isRead
                      ? theme.colorScheme.onSurfaceVariant
                      : theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.message,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: item.isRead
                            ? FontWeight.normal
                            : FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (!item.isRead) ...[
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.circle,
                                size: 8,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                unreadLabel,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                        Text(
                          DateFormat.yMMMd(
                            locale,
                          ).add_jm().format(item.createdAt),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (item.canShare)
                PopupMenuButton<_NotificationCardAction>(
                  tooltip: shareLabel,
                  enabled: !busy,
                  onSelected: (action) {
                    if (action == _NotificationCardAction.share) onShare();
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem<_NotificationCardAction>(
                      value: _NotificationCardAction.share,
                      child: Row(
                        children: [
                          const Icon(Icons.share_outlined),
                          const SizedBox(width: 8),
                          Flexible(child: Text(shareLabel)),
                        ],
                      ),
                    ),
                  ],
                ),
              if (busy)
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
