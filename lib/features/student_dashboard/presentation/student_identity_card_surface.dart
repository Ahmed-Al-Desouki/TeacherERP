import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/core/theme/app_colors.dart';
import 'package:smart_teacher_erp/core/widgets/app_qr_code.dart';
import 'package:smart_teacher_erp/features/student_dashboard/domain/student_dashboard_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class SilverCardSurface extends StatelessWidget {
  const SilverCardSurface({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: .10),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: theme.colorScheme.surface),
            CustomPaint(
              painter: _StudentCardAccentPainter(
                primary: AppColors.primary,
                secondary: AppColors.secondary,
                amber: AppColors.studentCardAmberTrim,
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}

class StudentQrTile extends StatelessWidget {
  const StudentQrTile({super.key, required this.card, required this.size});
  final StudentCardData card;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
    ),
    child: AppQrCode(
      data: card.qrCode,
      label: AppLocalizations.of(context)!.studentCard,
      fileName: 'student-id-qr',
      size: size - 10,
      compact: true,
    ),
  );
}

class _StudentCardAccentPainter extends CustomPainter {
  const _StudentCardAccentPainter({
    required this.primary,
    required this.secondary,
    required this.amber,
  });

  final Color primary;
  final Color secondary;
  final Color amber;

  @override
  void paint(Canvas canvas, Size size) {
    final tabLeft = size.width * .09;
    const tabWidth = 22.0;
    const tabHeight = 32.0;
    final ribbonPath = Path()
      ..moveTo(tabLeft, 0)
      ..lineTo(tabLeft + tabWidth, 0)
      ..lineTo(tabLeft + tabWidth, tabHeight - 1)
      ..lineTo(tabLeft + tabWidth / 2, tabHeight - 8)
      ..lineTo(tabLeft, tabHeight - 1)
      ..close();
    final tagRect = Rect.fromLTWH(tabLeft, 0, tabWidth, tabHeight);
    final ribbon = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [primary, secondary],
      ).createShader(tagRect);
    canvas.drawPath(ribbonPath, ribbon);

    final ribbonFold = Path()
      ..moveTo(tabLeft + tabWidth / 2, 0)
      ..lineTo(tabLeft + tabWidth, 0)
      ..lineTo(tabLeft + tabWidth, tabHeight - 1)
      ..lineTo(tabLeft + tabWidth / 2, tabHeight - 8)
      ..close();
    canvas.drawPath(ribbonFold, Paint()..color = secondary);

    final trim = Paint()
      ..color = amber.withValues(alpha: .48)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    const inset = 9.0;
    const cut = 16.0;
    final path = Path()
      ..moveTo(inset + cut, inset)
      ..lineTo(size.width - inset - cut, inset)
      ..lineTo(size.width - inset, inset + cut)
      ..lineTo(size.width - inset, size.height - inset - cut)
      ..lineTo(size.width - inset - cut, size.height - inset)
      ..lineTo(inset + cut, size.height - inset)
      ..lineTo(inset, size.height - inset - cut)
      ..lineTo(inset, inset + cut)
      ..close();
    canvas.drawPath(path, trim);
  }

  @override
  bool shouldRepaint(covariant _StudentCardAccentPainter oldDelegate) =>
      primary != oldDelegate.primary ||
      secondary != oldDelegate.secondary ||
      amber != oldDelegate.amber;
}
