import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/teacher_access_request.dart';

class TeacherRequestReviewPanel extends StatelessWidget {
  const TeacherRequestReviewPanel({
    super.key,
    required this.preview,
    required this.approval,
    required this.wasRejected,
    required this.isLoading,
    required this.onApprove,
    required this.onReject,
    required this.onScanAgain,
  });

  final TeacherRequestPreview? preview;
  final TeacherRequestApproval? approval;
  final bool wasRejected;
  final bool isLoading;
  final VoidCallback onApprove;
  final ValueChanged<String?> onReject;
  final VoidCallback onScanAgain;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final result = approval;
    if (result != null || wasRejected) {
      final succeeded = result != null;
      final color = succeeded
          ? const Color(0xFF16A34A)
          : Theme.of(context).colorScheme.error;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsetsDirectional.all(18),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: color.withValues(alpha: 0.18)),
            ),
            child: Column(
              children: [
                Icon(
                  succeeded ? Icons.check_circle_rounded : Icons.cancel_rounded,
                  size: 48,
                  color: color,
                ),
                const SizedBox(height: 10),
                Text(
                  succeeded
                      ? strings.teacherRequestApproveSuccess
                      : strings.teacherRequestRejectSuccess,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (result != null) ...[
                  const SizedBox(height: 5),
                  Text(
                    result.fullName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppButton(
            label: strings.teacherRequestScanAgain,
            variant: AppButtonVariant.primaryGradient,
            icon: Icons.qr_code_scanner_rounded,
            isExpanded: true,
            onPressed: onScanAgain,
          ),
        ],
      );
    }

    final request = preview;
    if (request == null) return const SizedBox.shrink();
    final locale = Localizations.localeOf(context).toLanguageTag();
    final expiryText = DateFormat.yMMMd(
      locale,
    ).add_jm().format(request.expiresAtUtc.toLocal());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsetsDirectional.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Icon(
                        Icons.person_outline_rounded,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      request.fullName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _DetailRow(
                icon: Icons.email_outlined,
                label: strings.email,
                value: request.email,
                ltr: true,
              ),
              const SizedBox(height: 12),
              _DetailRow(
                icon: Icons.menu_book_outlined,
                label: strings.teacherRequestSubject,
                value: request.subject,
              ),
              if (request.note?.trim().isNotEmpty == true) ...[
                const SizedBox(height: 12),
                _DetailRow(
                  icon: Icons.notes_rounded,
                  label: strings.teacherRequestNote,
                  value: request.note!.trim(),
                ),
              ],
              const SizedBox(height: 12),
              _DetailRow(
                icon: Icons.schedule_rounded,
                label: strings.teacherRequestQrExpires,
                value: expiryText,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _DecisionButton(
                label: strings.teacherRequestApprove,
                icon: Icons.check_rounded,
                color: const Color(0xFF16A34A),
                isLoading: isLoading,
                onPressed: onApprove,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _DecisionButton(
                label: strings.teacherRequestReject,
                icon: Icons.close_rounded,
                color: Theme.of(context).colorScheme.error,
                isLoading: isLoading,
                onPressed: () => _showRejectDialog(context, strings),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _showRejectDialog(
    BuildContext context,
    AppLocalizations strings,
  ) async {
    final controller = TextEditingController();
    final reason = await showDialog<String?>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.teacherRequestReject),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 300,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: strings.teacherRequestReason,
            hintText: strings.teacherRequestReasonHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(strings.teacherRequestCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: Text(strings.teacherRequestReject),
          ),
        ],
      ),
    );
    controller.dispose();
    if (reason != null) onReject(reason.isEmpty ? null : reason);
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.ltr = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool ltr;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 19, color: scheme.primary),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                textDirection: ltr ? ui.TextDirection.ltr : null,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DecisionButton extends StatelessWidget {
  const _DecisionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.isLoading,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final Color color;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => FilledButton.icon(
    style: FilledButton.styleFrom(
      backgroundColor: color,
      foregroundColor: Colors.white,
      padding: const EdgeInsetsDirectional.symmetric(vertical: 13),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
    ),
    onPressed: isLoading ? null : onPressed,
    icon: Icon(icon, size: 19),
    label: isLoading
        ? const SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.white,
            ),
          )
        : Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
  );
}
