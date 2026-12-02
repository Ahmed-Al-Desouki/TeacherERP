import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/core/theme/app_colors.dart';
import 'package:smart_teacher_erp/core/widgets/app_avatar.dart';
import 'package:smart_teacher_erp/features/student_dashboard/domain/student_dashboard_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'student_identity_card_surface.dart';

class StudentCardFront extends StatelessWidget {
  const StudentCardFront({
    super.key,
    required this.card,
    this.isOffline = false,
  });
  final StudentCardData card;
  final bool isOffline;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final direction = Directionality.of(context);
    final number = card.studentId.replaceAll('-', '');
    final shortId = number.length > 8
        ? number.substring(number.length - 8)
        : number;
    return SilverCardSurface(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 28, 18),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Row(
                    textDirection: TextDirection.ltr,
                    children: [
                      AppAvatar(
                        semanticLabel: l10n.studentProfileImage,
                        imageUrl: card.profileImageUrl,
                        displayName: card.fullName,
                        size: 76,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Directionality(
                          textDirection: direction,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: direction == TextDirection.rtl
                                ? CrossAxisAlignment.start
                                : CrossAxisAlignment.end,
                            children: [
                              Text(
                                card.fullName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: direction == TextDirection.rtl
                                    ? TextAlign.right
                                    : TextAlign.left,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: theme.colorScheme.onSurface,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  height: 1.05,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                l10n.studentNumber(shortId),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: direction == TextDirection.rtl
                                    ? TextAlign.right
                                    : TextAlign.left,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Wrap(
                                alignment: WrapAlignment.end,
                                spacing: 6,
                                runSpacing: 5,
                                children: [
                                  _StudentCardBadge(
                                    label: l10n.studentRole,
                                    icon: Icons.school_outlined,
                                  ),
                                  _StudentCardBadge(
                                    label: l10n.activeStatus,
                                    icon: Icons.verified_rounded,
                                    active: true,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    l10n.studentIdCardFlipHint,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            if (isOffline)
              Align(
                alignment: Alignment.topRight,
                child: _OfflineBadge(label: l10n.studentOfflineCopy),
              ),
          ],
        ),
      ),
    );
  }
}

class _StudentCardBadge extends StatelessWidget {
  const _StudentCardBadge({
    required this.label,
    required this.icon,
    this.active = false,
  });

  final String label;
  final IconData icon;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = active
        ? AppColors.successAccent
        : colors.onPrimaryContainer;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: active ? AppColors.successContainer : colors.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: active ? AppColors.successAccent : colors.outlineVariant,
        ),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(9, 4, 9, 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfflineBadge extends StatelessWidget {
  const _OfflineBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsetsDirectional.fromSTEB(5, 3, 5, 3),
    decoration: BoxDecoration(
      color: AppColors.warningContainer,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.warningAccent.withValues(alpha: .35)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.cloud_done_outlined, size: 12, color: AppColors.warning),
        const SizedBox(width: 3),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            fontSize: 9,
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class StudentCardBack extends StatelessWidget {
  const StudentCardBack({super.key, required this.card});
  final StudentCardData card;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SilverCardSurface(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final qrSize = (constraints.maxHeight - 79).clamp(84.0, 124.0);
          return Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.studentAttendanceQrTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 5),
                StudentQrTile(card: card, size: qrSize),
                const SizedBox(height: 4),
                Text(
                  l10n.studentAttendanceQrHint,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
