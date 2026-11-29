import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_gradients.dart';

class AppCopyBanner extends StatefulWidget {
  const AppCopyBanner({
    super.key,
    required this.title,
    required this.value,
    required this.copyLabel,
    required this.copiedLabel,
    this.onCopied,
  });

  final String title;
  final String value;
  final String copyLabel;
  final String copiedLabel;
  final VoidCallback? onCopied;

  @override
  State<AppCopyBanner> createState() => _AppCopyBannerState();
}

class _AppCopyBannerState extends State<AppCopyBanner> {
  bool _copied = false;

  Future<void> _copy(BuildContext context) async {
    if (widget.value.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: widget.value));
    await HapticFeedback.selectionClick();
    if (!mounted) return;
    setState(() => _copied = true);
    widget.onCopied?.call();
  }

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: AppGradients.royalHero,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SelectableText(
                  widget.value,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.start,
                ),
              ),
              const SizedBox(width: 8),
              ActionChip(
                avatar: Icon(
                  _copied ? Icons.check_rounded : Icons.copy,
                  size: 16,
                  color: Colors.white,
                ),
                label: Text(
                  _copied ? widget.copiedLabel : widget.copyLabel,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: Colors.white.withValues(alpha: 0.12),
                side: BorderSide(color: Colors.white.withValues(alpha: 0.35)),
                onPressed: () => _copy(context),
              ),
            ],
          ),
          if (_copied)
            Semantics(
              liveRegion: true,
              child: Text(
                widget.copiedLabel,
                maxLines: 1,
                style: const TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
    ),
  );
}
