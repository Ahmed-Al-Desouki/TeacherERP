import 'package:flutter/material.dart';

import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';

Future<String?> showScheduleCancelDialog(BuildContext context) =>
    showDialog<String>(
      context: context,
      builder: (_) => const _ScheduleCancelDialog(),
    );

class _ScheduleCancelDialog extends StatefulWidget {
  const _ScheduleCancelDialog();

  @override
  State<_ScheduleCancelDialog> createState() => _ScheduleCancelDialogState();
}

class _ScheduleCancelDialogState extends State<_ScheduleCancelDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.scheduleConfirmCancelTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(strings.scheduleConfirmCancelBody),
            const SizedBox(height: 12),
            AppTextField(
              controller: _reason,
              label: strings.scheduleCancelReason,
              hint: strings.scheduleCancelReasonHint,
              maxLength: 300,
              maxLines: 2,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
        FilledButton.icon(
          onPressed: () {
            if (_reason.text.length > 300) return;
            Navigator.of(context).pop(_reason.text.trim());
          },
          icon: const Icon(Icons.event_busy_outlined),
          label: Text(strings.scheduleActionCancel),
        ),
      ],
    );
  }
}
