import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/shimmer_loading.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class InstaPayQrPanel extends StatelessWidget {
  const InstaPayQrPanel({
    super.key,
    required this.image,
    required this.onChange,
    required this.changeLabel,
    required this.title,
  });

  final Widget image;
  final VoidCallback? onChange;
  final String changeLabel;
  final String title;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(height: 190, child: image),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: onChange,
          icon: const Icon(Icons.add_a_photo_outlined),
          label: Text(changeLabel),
        ),
      ],
    ),
  );
}

class InstaPaySettingsLoading extends StatelessWidget {
  const InstaPaySettingsLoading({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
    children: const [
      AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShimmerLoading.rectangular(height: 18),
            SizedBox(height: 16),
            ShimmerLoading.rectangular(height: 190),
            SizedBox(height: 16),
            ShimmerLoading.rectangular(height: 56),
          ],
        ),
      ),
    ],
  );
}

class InstaPayQrPlaceholder extends StatelessWidget {
  const InstaPayQrPlaceholder({super.key});

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Theme.of(context).colorScheme.surfaceContainerHigh,
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.qr_code_2_rounded,
            size: 44,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 8),
          Text(AppLocalizations.of(context)!.financeInstaPayQrUnavailable),
        ],
      ),
    ),
  );
}
