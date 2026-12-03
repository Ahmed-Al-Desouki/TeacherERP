import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/features/notifications/domain/notification_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';
import 'notifications_cubit.dart';
import 'widgets/notification_card.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final Set<String> _sharingIds = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<NotificationsCubit>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notificationsTitle),
        leading: BackButton(onPressed: () => Navigator.of(context).maybePop()),
        actions: [
          TextButton(
            onPressed: () => _markAll(l10n),
            child: Text(l10n.notificationsMarkAllRead),
          ),
        ],
      ),
      body: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          if (state.loading) {
            return const _NotificationsSkeleton();
          }
          if (state.error && state.items.isEmpty) {
            return AppErrorState(
              title: l10n.notificationsTitle,
              message: l10n.notificationsLoadError,
              retryLabel: l10n.notificationsRetry,
              onRetry: () => context.read<NotificationsCubit>().load(),
            );
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 8),
                child: SegmentedButton<bool>(
                  segments: [
                    ButtonSegment(
                      value: false,
                      label: Text(l10n.notificationsAll),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text(l10n.notificationsUnread),
                    ),
                  ],
                  selected: {state.unreadOnly},
                  onSelectionChanged: (value) => context
                      .read<NotificationsCubit>()
                      .load(unreadOnly: value.first),
                ),
              ),
              Expanded(
                child: state.items.isEmpty
                    ? AppEmptyState(
                        title: state.unreadOnly
                            ? l10n.notificationsNoUnread
                            : l10n.notificationsEmpty,
                        icon: Icons.notifications_none_rounded,
                      )
                    : RefreshIndicator(
                        onRefresh: () =>
                            context.read<NotificationsCubit>().load(),
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                          children: [
                            for (final (index, item) in state.items.indexed)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0, end: 1),
                                  duration: Duration(
                                    milliseconds: 180 + (index * 35),
                                  ),
                                  builder: (context, value, child) => Opacity(
                                    opacity: value,
                                    child: Transform.translate(
                                      offset: Offset(0, 8 * (1 - value)),
                                      child: child,
                                    ),
                                  ),
                                  child: NotificationCard(
                                    item: item,
                                    busy:
                                        state.busyIds.contains(item.id) ||
                                        _sharingIds.contains(item.id),
                                    shareLabel: l10n.notificationsShareWhatsApp,
                                    unreadLabel: l10n.notificationsUnread,
                                    onOpen: () => _markRead(item, l10n),
                                    onShare: () => _share(item, l10n),
                                  ),
                                ),
                              ),
                            if (state.hasMore)
                              Center(
                                child: TextButton.icon(
                                  onPressed: state.loadingMore
                                      ? null
                                      : () => _loadMore(l10n),
                                  icon: state.loadingMore
                                      ? const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(Icons.expand_more),
                                  label: Text(l10n.notificationsLoadMore),
                                ),
                              ),
                          ],
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _markRead(NotificationItem item, AppLocalizations l10n) async {
    try {
      await context.read<NotificationsCubit>().markRead(item);
    } catch (_) {
      if (mounted) {
        showAppSnackBar(
          context,
          message: l10n.notificationsActionError,
          type: AppSnackBarType.error,
        );
      }
    }
  }

  Future<void> _markAll(AppLocalizations l10n) async {
    try {
      await context.read<NotificationsCubit>().markAllRead();
      if (mounted) {
        showAppSnackBar(
          context,
          message: l10n.notificationsMarkedAllRead,
          type: AppSnackBarType.success,
        );
      }
    } catch (_) {
      if (mounted) {
        showAppSnackBar(
          context,
          message: l10n.notificationsActionError,
          type: AppSnackBarType.error,
        );
      }
    }
  }

  Future<void> _loadMore(AppLocalizations l10n) async {
    try {
      await context.read<NotificationsCubit>().loadMore();
    } catch (_) {
      if (mounted) {
        showAppSnackBar(
          context,
          message: l10n.notificationsActionError,
          type: AppSnackBarType.error,
        );
      }
    }
  }

  Future<void> _share(NotificationItem item, AppLocalizations l10n) async {
    if (!_sharingIds.add(item.id)) return;
    setState(() {});
    try {
      final share = await context.read<NotificationsCubit>().loadShare(item.id);
      final uri = Uri.parse(share.whatsAppComposeUrl);
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication) &&
          mounted) {
        showAppSnackBar(
          context,
          message: l10n.notificationsShareError,
          type: AppSnackBarType.error,
        );
      }
    } catch (_) {
      if (mounted) {
        showAppSnackBar(
          context,
          message: l10n.notificationsShareError,
          type: AppSnackBarType.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _sharingIds.remove(item.id));
      }
    }
  }
}

class _NotificationsSkeleton extends StatelessWidget {
  const _NotificationsSkeleton();
  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: Theme.of(context).colorScheme.surface,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (var i = 0; i < 5; i++)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const CircleAvatar(radius: 21),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 14,
                            width: double.infinity,
                            color: base,
                          ),
                          const SizedBox(height: 10),
                          Container(height: 10, width: 120, color: base),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
