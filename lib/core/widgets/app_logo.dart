import 'package:flutter/material.dart';

/// Brand mark and wordmark for authentication and workspace headers.
class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.name = 'Smart Teacher ERP',
    this.tagline,
    this.markSize = 52,
    this.compact = false,
    this.brandMark,
    this.foregroundColor,
    this.alignment = MainAxisAlignment.center,
  });

  final String name;
  final String? tagline;
  final double markSize;
  final bool compact;
  final Widget? brandMark;
  final Color? foregroundColor;
  final MainAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final size = compact ? markSize * .76 : markSize;

    return Semantics(
      label: name,
      image: true,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: alignment,
        children: [
          SizedBox.square(
            dimension: size,
            child: brandMark ?? _DefaultBrandMark(size: size),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:
                      (compact
                              ? theme.textTheme.titleMedium
                              : theme.textTheme.titleLarge)
                          ?.copyWith(
                            color: foregroundColor ?? scheme.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                ),
                if (!compact && tagline != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    tagline!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DefaultBrandMark extends StatelessWidget {
  const _DefaultBrandMark({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: BorderRadius.circular(size * .28),
      ),
      child: CustomPaint(
        painter: _OpenBookPainter(
          foreground: scheme.onPrimary,
          accent: scheme.secondary,
        ),
      ),
    );
  }
}

class _OpenBookPainter extends CustomPainter {
  const _OpenBookPainter({required this.foreground, required this.accent});

  final Color foreground;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 52;
    final pagePaint = Paint()
      ..color = foreground
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4 * scale
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final pages = Path()
      ..moveTo(9 * scale, 15 * scale)
      ..cubicTo(
        14 * scale,
        13 * scale,
        19 * scale,
        15 * scale,
        24 * scale,
        19 * scale,
      )
      ..lineTo(24 * scale, 38 * scale)
      ..cubicTo(
        19 * scale,
        34 * scale,
        14 * scale,
        32 * scale,
        9 * scale,
        34 * scale,
      )
      ..close()
      ..moveTo(28 * scale, 19 * scale)
      ..cubicTo(
        33 * scale,
        15 * scale,
        38 * scale,
        13 * scale,
        43 * scale,
        15 * scale,
      )
      ..lineTo(43 * scale, 34 * scale)
      ..cubicTo(
        38 * scale,
        32 * scale,
        33 * scale,
        34 * scale,
        28 * scale,
        38 * scale,
      )
      ..close();
    canvas.drawPath(pages, pagePaint);
    canvas.drawLine(
      Offset(26 * scale, 18 * scale),
      Offset(26 * scale, 39 * scale),
      pagePaint,
    );
    canvas.drawCircle(
      Offset(38 * scale, 10 * scale),
      3 * scale,
      Paint()..color = accent,
    );
  }

  @override
  bool shouldRepaint(covariant _OpenBookPainter oldDelegate) =>
      oldDelegate.foreground != foreground || oldDelegate.accent != accent;
}
