import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';

Future<String?> showEnrollmentCodeDialog(BuildContext context) =>
    showDialog<String>(
      context: context,
      builder: (_) => const _EnrollmentCodeDialog(),
    );

class _EnrollmentCodeDialog extends StatefulWidget {
  const _EnrollmentCodeDialog();

  @override
  State<_EnrollmentCodeDialog> createState() => _EnrollmentCodeDialogState();
}

class _EnrollmentCodeDialogState extends State<_EnrollmentCodeDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.enrollmentCodeDialogTitle),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(
              controller: _controller,
              label: strings.enrollmentCodeLabel,
              hint: strings.enrollmentCodeHint,
              maxLength: 160,
              validator: (value) {
                final code = value?.trim() ?? '';
                if (code.isEmpty) return strings.enrollmentCodeRequired;
                if (code.length > 160) return strings.enrollmentCodeLimit;
                return null;
              },
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () async {
                final code = await showEnrollmentQrScanner(context);
                if (code == null || !mounted) return;
                _controller.text = code;
              },
              icon: const Icon(Icons.qr_code_scanner_rounded),
              label: Text(strings.teacherRequestScannerHint),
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
            if (_formKey.currentState!.validate()) {
              Navigator.of(context).pop(_controller.text.trim());
            }
          },
          icon: const Icon(Icons.send_rounded),
          label: Text(strings.enrollmentSendRequest),
        ),
      ],
    );
  }
}

Future<String?> showEnrollmentQrScanner(BuildContext context) =>
    showDialog<String>(
      context: context,
      builder: (_) => const _EnrollmentQrScannerDialog(),
    );

class _EnrollmentQrScannerDialog extends StatefulWidget {
  const _EnrollmentQrScannerDialog();

  @override
  State<_EnrollmentQrScannerDialog> createState() =>
      _EnrollmentQrScannerDialogState();
}

class _EnrollmentQrScannerDialogState extends State<_EnrollmentQrScannerDialog>
    with WidgetsBindingObserver {
  late final MobileScannerController _scanner = MobileScannerController(
    autoStart: false,
    formats: const [BarcodeFormat.qrCode],
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  bool _locked = false;
  bool _starting = false;
  bool _startupTimedOut = false;
  Timer? _startupTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _startScanner());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _startupTimer?.cancel();
    unawaited(_scanner.dispose());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        unawaited(_startScanner());
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
        if (_scanner.value.hasCameraPermission) {
          unawaited(_scanner.stop());
        }
    }
  }

  Future<void> _startScanner() async {
    if (!mounted || _locked || _starting || _scanner.value.isRunning) return;
    _starting = true;
    _startupTimedOut = false;
    _startupTimer?.cancel();
    _startupTimer = Timer(const Duration(seconds: 12), () {
      if (mounted && !_scanner.value.isInitialized) {
        setState(() => _startupTimedOut = true);
      }
    });
    try {
      await _scanner.start();
    } finally {
      _starting = false;
      _startupTimer?.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.enrollmentCodeDialogTitle),
      content: SizedBox(
        width: 360,
        height: 300,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: MobileScanner(
            controller: _scanner,
            onDetect: (capture) {
              if (_locked) return;
              for (final barcode in capture.barcodes) {
                final value = _joinCodeFromScan(barcode.rawValue);
                if (value != null && value.isNotEmpty) {
                  _locked = true;
                  Navigator.of(context).pop(value);
                  break;
                }
              }
            },
            errorBuilder: (context, error) => Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      strings.teacherRequestCameraUnavailable,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: _startScanner,
                      icon: const Icon(Icons.refresh_rounded),
                      label: Text(strings.workspaceRetry),
                    ),
                  ],
                ),
              ),
            ),
            placeholderBuilder: (_) => Center(
              child: _startupTimedOut
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          strings.teacherRequestCameraUnavailable,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: _startScanner,
                          icon: const Icon(Icons.refresh_rounded),
                          label: Text(strings.workspaceRetry),
                        ),
                      ],
                    )
                  : const CircularProgressIndicator(),
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
      ],
    );
  }
}

String? _joinCodeFromScan(String? rawValue) {
  final value = rawValue?.trim();
  if (value == null || value.isEmpty) return null;
  final uri = Uri.tryParse(value);
  if (uri == null || uri.scheme.isEmpty) return value;
  if (uri.scheme != 'smartteachererp' || uri.host != 'join-group') {
    return value;
  }
  final codes = uri.queryParametersAll['code'];
  return codes?.length == 1 ? codes!.single : value;
}

Future<String?> showEnrollmentRejectDialog(BuildContext context) =>
    showDialog<String>(
      context: context,
      builder: (_) => const _EnrollmentRejectDialog(),
    );

class _EnrollmentRejectDialog extends StatefulWidget {
  const _EnrollmentRejectDialog();

  @override
  State<_EnrollmentRejectDialog> createState() =>
      _EnrollmentRejectDialogState();
}

class _EnrollmentRejectDialogState extends State<_EnrollmentRejectDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.enrollmentRejectTitle),
      content: Form(
        key: _formKey,
        child: AppTextField(
          controller: _controller,
          label: strings.enrollmentRejectNote,
          hint: strings.enrollmentRejectNoteHint,
          maxLength: 300,
          maxLines: 3,
          validator: (value) => (value?.length ?? 0) > 300
              ? strings.enrollmentRejectNoteLimit
              : null,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.of(context).pop(_controller.text.trim());
            }
          },
          child: Text(strings.enrollmentReject),
        ),
      ],
    );
  }
}

Future<bool> showEnrollmentConfirmation(
  BuildContext context, {
  required String title,
  required String body,
  required String confirmLabel,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(AppLocalizations.of(dialogContext)!.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    ) ??
    false;
