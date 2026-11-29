import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/center_models.dart';

class CenterSummaryHero extends StatelessWidget {
  const CenterSummaryHero({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        gradient: AppGradients.workspaceHero,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: .16),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      padding: const EdgeInsetsDirectional.fromSTEB(18, 17, 18, 17),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .14),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white.withValues(alpha: .2)),
            ),
            child: const Icon(Icons.school_rounded, color: Colors.white),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.centersTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  strings.centerHubDescription,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: .86),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CenterIconBadge extends StatelessWidget {
  const CenterIconBadge({
    super.key,
    required this.icon,
    this.color,
    this.size = 44,
  });

  final IconData icon;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final accent = color ?? Theme.of(context).colorScheme.primary;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: accent.withValues(alpha: .11),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(icon, color: accent, size: 22),
    );
  }
}

class CenterRequestStatusBadge extends StatelessWidget {
  const CenterRequestStatusBadge({super.key, required this.status});

  final CenterJoinRequestStatus status;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final semantic = switch (status) {
      CenterJoinRequestStatus.pending => (
        AppColors.warningAccent,
        Icons.schedule_rounded,
        strings.centerRequestPending,
      ),
      CenterJoinRequestStatus.approved => (
        AppColors.success,
        Icons.check_circle_outline_rounded,
        strings.centerRequestApproved,
      ),
      CenterJoinRequestStatus.rejected => (
        scheme.error,
        Icons.cancel_outlined,
        strings.centerRequestRejected,
      ),
      CenterJoinRequestStatus.cancelled => (
        scheme.onSurfaceVariant,
        Icons.remove_circle_outline_rounded,
        strings.centerRequestCancelled,
      ),
    };
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(9, 5, 9, 5),
      decoration: BoxDecoration(
        color: semantic.$1.withValues(alpha: .11),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(semantic.$2, size: 14, color: semantic.$1),
          const SizedBox(width: 5),
          Text(
            semantic.$3,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: semantic.$1,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class CenterLoadingList extends StatelessWidget {
  const CenterLoadingList({super.key, this.count = 3});

  final int count;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Shimmer.fromColors(
      baseColor: scheme.surfaceContainerHighest,
      highlightColor: scheme.surface,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
        itemCount: count,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) => AppCard(
          child: Row(
            children: [
              const CircleAvatar(radius: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 15, width: 140, color: Colors.white),
                    const SizedBox(height: 9),
                    Container(height: 12, width: 200, color: Colors.white),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
