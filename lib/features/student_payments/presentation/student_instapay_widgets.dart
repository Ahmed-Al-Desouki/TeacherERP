import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:smart_teacher_erp/core/utils/instapay_link.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/features/student_payments/domain/student_payment_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class StudentInstaPayPanel extends StatelessWidget {
  const StudentInstaPayPanel({super.key, required this.details});
  final InstaPayDetails details;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (!isValidInstaPayPaymentLink(details.link)) {
      return AppCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(l10n.studentPaymentInstaPayMisconfigured)),
          ],
        ),
      );
    }

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.studentPaymentInstaPayLink,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Semantics(
                    link: true,
                    label: l10n.studentPaymentOpenInstaPay,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => _openLink(context),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          12,
                          12,
                          4,
                          12,
                        ),
                        child: Text(
                          details.link,
                          textDirection: TextDirection.ltr,
                          textAlign: TextAlign.start,
                          softWrap: true,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                decoration: TextDecoration.underline,
                              ),
                        ),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.linkCopy,
                  onPressed: () => _copyLink(context),
                  icon: const Icon(Icons.copy_rounded),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _openLink(context),
            icon: const Icon(Icons.open_in_new_rounded),
            label: Text(l10n.studentPaymentOpenInstaPay),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.studentPaymentInstaPayQr,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 10),
          Center(
            child: Material(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: details.qrImageUrl.isEmpty
                    ? null
                    : () => _showQrPreview(context),
                child: Container(
                  width: 204,
                  height: 204,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outlineVariant,
                    ),
                  ),
                  child: details.qrImageUrl.isEmpty
                      ? _QrUnavailable(
                          message: l10n.studentPaymentQrUnavailable,
                        )
                      : _InstaPayQrImage(url: details.qrImageUrl, size: 184),
                ),
              ),
            ),
          ),
          if (details.qrImageUrl.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              l10n.studentPaymentQrTapToEnlarge,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _copyLink(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await Clipboard.setData(ClipboardData(text: details.link));
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: l10n.linkCopied,
        type: AppSnackBarType.success,
      );
    } catch (_) {
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: l10n.studentPaymentCopyFailed,
        type: AppSnackBarType.error,
      );
    }
  }

  Future<void> _openLink(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final opened = await launchUrl(
        Uri.parse(details.link.trim()),
        mode: LaunchMode.externalApplication,
      );
      if (!opened && context.mounted) {
        showAppSnackBar(
          context,
          message: l10n.studentPaymentOpenInstaPayFailed,
          type: AppSnackBarType.error,
        );
      }
    } catch (_) {
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: l10n.studentPaymentOpenInstaPayFailed,
        type: AppSnackBarType.error,
      );
    }
  }

  Future<void> _showQrPreview(BuildContext context) => showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final l10n = AppLocalizations.of(dialogContext)!;
      return Dialog(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(child: Text(l10n.studentPaymentInstaPayQr)),
                  IconButton(
                    tooltip: MaterialLocalizations.of(
                      dialogContext,
                    ).closeButtonTooltip,
                    onPressed: () => Navigator.pop(dialogContext),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              InteractiveViewer(
                minScale: 0.8,
                maxScale: 4,
                child: _InstaPayQrImage(url: details.qrImageUrl, size: 300),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _InstaPayQrImage extends StatelessWidget {
  const _InstaPayQrImage({required this.url, required this.size});
  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SizedBox.square(
      dimension: size,
      child: Image.network(
        url,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : const Center(child: CircularProgressIndicator()),
        errorBuilder: (_, _, _) =>
            _QrUnavailable(message: l10n.studentPaymentQrUnavailable),
      ),
    );
  }
}

class _QrUnavailable extends StatelessWidget {
  const _QrUnavailable({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.qr_code_2_rounded,
            size: 42,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 6),
          Text(message, textAlign: TextAlign.center),
        ],
      ),
    ),
  );
}

class StudentInstaPaySteps extends StatelessWidget {
  const StudentInstaPaySteps({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final steps = [
      (
        Icons.open_in_new_rounded,
        l10n.studentPaymentInstaPayStep1Title,
        l10n.studentPaymentInstaPayStep1Body,
      ),
      (
        Icons.account_balance_wallet_outlined,
        l10n.studentPaymentInstaPayStep2Title,
        l10n.studentPaymentInstaPayStep2Body,
      ),
      (
        Icons.receipt_long_outlined,
        l10n.studentPaymentInstaPayStep3Title,
        l10n.studentPaymentInstaPayStep3Body,
      ),
    ];
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.studentPaymentInstaPayStepsTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < steps.length; i++) ...[
            if (i > 0) const Divider(height: 16),
            _InstaPayStep(
              number: i + 1,
              icon: steps[i].$1,
              title: steps[i].$2,
              description: steps[i].$3,
            ),
          ],
        ],
      ),
    );
  }
}

class StudentInstaPayAvailabilityNotice extends StatelessWidget {
  const StudentInstaPayAvailabilityNotice({
    super.key,
    required this.hasSettings,
  });

  final bool hasSettings;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              hasSettings
                  ? l10n.studentPaymentInstaPayMisconfigured
                  : l10n.studentPaymentNoInstaPay,
            ),
          ),
        ],
      ),
    );
  }
}

class _InstaPayStep extends StatelessWidget {
  const _InstaPayStep({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
  });

  final int number;
  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CircleAvatar(
        radius: 19,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        child: Icon(
          icon,
          size: 20,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$number. $title',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 2),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
