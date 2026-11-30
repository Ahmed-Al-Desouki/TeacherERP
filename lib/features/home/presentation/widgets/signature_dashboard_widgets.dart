import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/networking/api_constants.dart';
import 'package:smart_teacher_erp/core/networking/api_service.dart';
import 'package:smart_teacher_erp/core/theme/app_colors.dart';
import 'package:smart_teacher_erp/core/theme/app_gradients.dart';
import 'package:smart_teacher_erp/core/utils/app_formatters.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/app_qr_code.dart';
import 'package:smart_teacher_erp/features/workspace/domain/workspace_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class SignatureDashboardHeader extends StatelessWidget {
  const SignatureDashboardHeader({
    super.key,
    required this.greeting,
    required this.title,
    required this.workspaceName,
    required this.unreadCount,
    required this.workspaceTooltip,
    required this.notificationsTooltip,
    required this.onWorkspaceTap,
    required this.onNotificationsTap,
    this.subtitle,
  });

  final String greeting;
  final String title;
  final String? subtitle;
  final String workspaceName;
  final int unreadCount;
  final String workspaceTooltip;
  final String notificationsTooltip;
  final VoidCallback onWorkspaceTap;
  final VoidCallback onNotificationsTap;

  /// Distance from the top of the screen to where the content (spotlight card)
  /// starts. The card overlaps the lower part of the hero by [_cardOverlap].
  static double contentTop(BuildContext context, {required bool hasSubtitle}) =>
      MediaQuery.paddingOf(context).top + (hasSubtitle ? 180 : 150);

  // Extends the curved blue edge down beside the spotlight card to match the
  // angled wings in the dashboard reference.
  static const double _cardOverlap = 80;

  static double heroHeight(BuildContext context, {required bool hasSubtitle}) =>
      contentTop(context, hasSubtitle: hasSubtitle) + _cardOverlap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasSubtitle = subtitle != null && subtitle!.isNotEmpty;
    final inset = MediaQuery.paddingOf(context).top;
    return ClipPath(
      clipper: _CurvedHeaderClipper(),
      child: Container(
        height: heroHeight(context, hasSubtitle: hasSubtitle),
        padding: EdgeInsets.zero,
        decoration: const BoxDecoration(gradient: AppGradients.workspaceHero),
        child: Stack(
          children: [
            const Positioned.fill(
              child: CustomPaint(painter: _DashboardGridPainter()),
            ),
            PositionedDirectional(
              top: inset + 12,
              start: 20,
              end: 20,
              child: Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: _WorkspacePill(
                        name: workspaceName,
                        tooltip: workspaceTooltip,
                        onTap: onWorkspaceTap,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Semantics(
                    label: notificationsTooltip,
                    button: true,
                    child: IconButton(
                      tooltip: notificationsTooltip,
                      onPressed: onNotificationsTap,
                      style: IconButton.styleFrom(
                        minimumSize: const Size(44, 44),
                        backgroundColor: Colors.white.withValues(alpha: .1),
                        foregroundColor: Colors.white,
                        shape: CircleBorder(
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: .18),
                          ),
                        ),
                      ),
                      icon: Badge(
                        isLabelVisible: unreadCount > 0,
                        label: Text(unreadCount > 99 ? '99+' : '$unreadCount'),
                        child: const Icon(Icons.notifications_none_rounded),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            PositionedDirectional(
              top: inset + 78,
              start: 20,
              end: 76,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    greeting,
                    textAlign: TextAlign.start,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: .82),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    textAlign: TextAlign.start,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.headlineLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (hasSubtitle) ...[
                    const SizedBox(height: 6),
                    Text(
                      subtitle!,
                      textAlign: TextAlign.start,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.white.withValues(alpha: .78),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            PositionedDirectional(
              top: inset + 82,
              end: 20,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.amberAccent.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppColors.amberAccent.withValues(alpha: .34),
                  ),
                ),
                child: const Icon(
                  Icons.school_outlined,
                  size: 27,
                  color: AppColors.amberAccent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkspacePill extends StatelessWidget {
  const _WorkspacePill({
    required this.name,
    required this.tooltip,
    required this.onTap,
  });

  final String name;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    label: tooltip,
    button: true,
    child: Material(
      color: Colors.white.withValues(alpha: .1),
      shape: StadiumBorder(
        side: BorderSide(color: Colors.white.withValues(alpha: .2)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 20,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _DashboardGridPainter extends CustomPainter {
  const _DashboardGridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final dot = Paint()..color = Colors.white.withValues(alpha: .075);
    final geometry = Paint()
      ..color = Colors.white.withValues(alpha: .055)
      ..style = PaintingStyle.stroke
      ..strokeWidth = .7;
    for (var x = 12.0; x < size.width; x += 22) {
      for (var y = 12.0; y < size.height; y += 22) {
        canvas.drawCircle(Offset(x, y), 1.1, dot);
      }
    }
    for (var x = -size.height; x < size.width; x += 76) {
      final path = Path()
        ..moveTo(x, 0)
        ..lineTo(x + size.height * .55, size.height)
        ..lineTo(x + size.height * .9, size.height)
        ..lineTo(x + size.height * .35, 0)
        ..close();
      canvas.drawPath(path, geometry);
    }
  }

  @override
  bool shouldRepaint(covariant _DashboardGridPainter oldDelegate) => false;
}

class DashboardSpotlight extends StatelessWidget {
  const DashboardSpotlight({
    super.key,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onPressed,
    this.live = false,
    this.showStatusBadge = true,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onPressed;
  final bool live;
  final bool showStatusBadge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppGradients.spotlight,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: .28)),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: .24),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (showStatusBadge) ...[
                const SizedBox(width: 10),
                _SpotlightBadge(
                  label: live ? l10n.liveSession : l10n.upcomingSessions,
                  live: live,
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.start,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: .88),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 48,
            child: FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.textPrimary,
                elevation: 0,
                shape: const StadiumBorder(),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      actionLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(Icons.qr_code_scanner_rounded),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpotlightBadge extends StatelessWidget {
  const _SpotlightBadge({required this.label, required this.live});
  final String label;
  final bool live;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.darkSuccess.withValues(alpha: .16),
      borderRadius: BorderRadius.circular(30),
      border: Border.all(color: AppColors.darkSuccess.withValues(alpha: .9)),
      boxShadow: [
        BoxShadow(
          color: AppColors.darkSuccess.withValues(alpha: live ? .5 : .28),
          blurRadius: 14,
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (live) ...[
            const Icon(Icons.circle, size: 8, color: AppColors.darkSuccess),
            const SizedBox(width: 6),
          ] else ...[
            const Icon(
              Icons.event_available_outlined,
              size: 14,
              color: AppColors.amberAccent,
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppColors.successContainer,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    ),
  );
}

class DashboardMetricGrid extends StatelessWidget {
  const DashboardMetricGrid({
    super.key,
    required this.metrics,
    required this.labels,
    this.collectedAmount,
  });

  final Map<String, double> metrics;
  final List<(String, String, IconData, Color)> labels;
  final double? collectedAmount;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = constraints.maxWidth > 700 ? 4 : 2;
      final tiles = <Widget>[
        for (final item in labels)
          _DashboardMetricTile(
            label: item.$2,
            value: item.$1 == 'monthlyCollection'
                ? (collectedAmount ?? 0)
                : metrics[item.$1] ?? 0,
            icon: item.$3,
            accent: item.$4,
            monthly: item.$1 == 'monthlyCollection',
          ),
      ];
      // Rows size to their tallest tile so two-line labels never overflow.
      return Column(
        children: [
          for (var start = 0; start < tiles.length; start += columns) ...[
            if (start > 0) const SizedBox(height: 12),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var column = 0; column < columns; column++) ...[
                    if (column > 0) const SizedBox(width: 12),
                    Expanded(
                      child: start + column < tiles.length
                          ? tiles[start + column]
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      );
    },
  );
}

class _DashboardMetricTile extends StatelessWidget {
  const _DashboardMetricTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
    required this.monthly,
  });
  final String label;
  final double value;
  final IconData icon;
  final Color accent;
  final bool monthly;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: .06),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: .13),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accent, size: 22),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                monthly
                    ? '${value.toStringAsFixed(2)} ج.م'
                    : value.toStringAsFixed(0),
                maxLines: 1,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StudentPassCard extends StatefulWidget {
  const StudentPassCard({
    super.key,
    required this.studentId,
    required this.nameLabel,
    required this.statusLabel,
  });
  final String studentId;
  final String nameLabel;
  final String statusLabel;

  @override
  State<StudentPassCard> createState() => _StudentPassCardState();
}

class _StudentPassCardState extends State<StudentPassCard> {
  late final Future<Object?> _studentCard = getIt<ApiService>().get(
    ApiConstants.myStudentCard,
  );

  @override
  Widget build(BuildContext context) => Container(
    height: 190,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: .12),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Column(
        children: [
          Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(gradient: AppGradients.authHero),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, color: Colors.white70),
                const Spacer(),
                Text(
                  'Smart Student\nID Pass Card',
                  textAlign: TextAlign.end,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 112,
                  height: 112,
                  margin: const EdgeInsetsDirectional.only(
                    start: 14,
                    end: 14,
                    top: 10,
                    bottom: 10,
                  ),
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outlineVariant,
                    ),
                  ),
                  child: FutureBuilder<Object?>(
                    future: _studentCard,
                    builder: (context, snapshot) {
                      final data = snapshot.data;
                      final qrCode = data is Map<Object?, Object?>
                          ? data['qrCode']
                          : null;
                      if (qrCode is! String || qrCode.isEmpty) {
                        return Icon(
                          snapshot.connectionState == ConnectionState.waiting
                              ? Icons.hourglass_top_rounded
                              : Icons.qr_code_2_rounded,
                          size: 84,
                          color: AppColors.textPrimary,
                        );
                      }
                      return AppQrCode(
                        data: qrCode,
                        label: widget.nameLabel,
                        fileName: 'student-id-qr',
                        compact: true,
                        size: 98,
                      );
                    },
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(end: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          widget.nameLabel,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.studentId,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 9),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.successAccent.withValues(
                              alpha: .12,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            child: Text(
                              widget.statusLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: AppColors.successAccent,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class OwnerMoneyStrip extends StatelessWidget {
  const OwnerMoneyStrip({super.key, required this.dashboard});

  final RoleDashboard dashboard;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rows = <(String, String, IconData)>[
      (
        l10n.pendingAmount,
        _money(dashboard.pendingPaymentAmount),
        Icons.receipt_long_outlined,
      ),
      (
        l10n.outstandingDebt,
        _money(dashboard.outstandingDebtAmount),
        Icons.monetization_on_outlined,
      ),
      (
        l10n.platformCommission,
        _money(dashboard.outstandingCommissionAmount),
        Icons.account_balance_outlined,
      ),
      (
        l10n.outstandingDebtCount,
        '${dashboard.outstandingDebtCount}',
        Icons.account_balance_wallet_outlined,
      ),
    ];
    final theme = Theme.of(context);
    return AppCard(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final row in rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: Row(
                children: [
                  Icon(
                    row.$3,
                    size: 20,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      row.$1,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    row.$2,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  String _money(double value) => '${value.toStringAsFixed(2)} ج.م';
}

class UpcomingSessionList extends StatelessWidget {
  const UpcomingSessionList({super.key, required this.sessions});
  final List<UpcomingSession> sessions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (sessions.isEmpty) {
      return AppCard(child: Text(l10n.noUpcomingSessions));
    }
    return Column(
      children: [
        for (final session in sessions)
          AppCard(
            child: Row(
              children: [
                const Icon(Icons.event_available_outlined),
                const SizedBox(width: 12),
                Expanded(child: Text(session.groupName)),
                Text(
                  AppFormatters.time(
                    session.startTimeUtc,
                    locale: Localizations.localeOf(context),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _CurvedHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => Path()
    ..lineTo(0, size.height - 44)
    ..quadraticBezierTo(
      size.width / 2,
      size.height + 12,
      size.width,
      size.height - 44,
    )
    ..lineTo(size.width, 0)
    ..close();

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
