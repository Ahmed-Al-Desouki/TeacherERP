import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gal/gal.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../utils/show_snack_bar.dart';
import '../../l10n/app_localizations.dart';
import 'app_card.dart';

/// Shared QR presentation for server-issued credentials and scan codes.
/// Compact instances open a full QR action sheet when tapped.
class AppQrCode extends StatelessWidget {
  const AppQrCode({
    super.key,
    required this.data,
    required this.label,
    required this.fileName,
    this.description,
    this.size = 200,
    this.compact = false,
  });

  final String data;
  final String label;
  final String fileName;
  final String? description;
  final double size;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final qr = _QrGraphic(data: data, size: size);
    if (compact) {
      return Semantics(
        button: true,
        label: AppLocalizations.of(context)!.qrOpenActions,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _openActions(context),
          child: Padding(padding: const EdgeInsets.all(4), child: qr),
        ),
      );
    }

    final strings = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: Theme.of(context).textTheme.titleMedium),
          if (description != null) ...[
            const SizedBox(height: 4),
            Text(
              description!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 14),
          Center(child: qr),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 4,
            runSpacing: 4,
            children: [
              TextButton.icon(
                onPressed: () => _copy(context),
                icon: const Icon(Icons.copy_rounded),
                label: Text(strings.qrCopy),
              ),
              TextButton.icon(
                onPressed: () => _share(context),
                icon: const Icon(Icons.share_outlined),
                label: Text(strings.qrShare),
              ),
              TextButton.icon(
                onPressed: () => _save(context),
                icon: const Icon(Icons.download_outlined),
                label: Text(strings.qrSave),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _openActions(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: AppQrCode(
            data: data,
            label: label,
            fileName: fileName,
            description: description,
            size: 220,
          ),
        ),
      ),
    );
  }

  Future<void> _copy(BuildContext context) async {
    final strings = AppLocalizations.of(context)!;
    try {
      await Clipboard.setData(ClipboardData(text: data));
      await HapticFeedback.selectionClick();
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: strings.qrCopied,
        type: AppSnackBarType.success,
      );
    } catch (_) {
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: strings.qrActionFailed,
        type: AppSnackBarType.error,
      );
    }
  }

  Future<Uint8List> _renderPng() async {
    const imageSize = 1024.0;
    const quietZone = 48.0;
    final painter = QrPainter(
      data: data,
      version: QrVersions.auto,
      gapless: true,
      color: Colors.black,
    );
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)..drawColor(Colors.white, BlendMode.src);
    canvas.save();
    canvas.translate(quietZone, quietZone);
    painter.paint(
      canvas,
      const Size(imageSize - quietZone * 2, imageSize - quietZone * 2),
    );
    canvas.restore();
    final image = await recorder.endRecording().toImage(
      imageSize.toInt(),
      imageSize.toInt(),
    );
    try {
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) throw StateError('Could not render QR image.');
      return byteData.buffer.asUint8List(
        byteData.offsetInBytes,
        byteData.lengthInBytes,
      );
    } finally {
      image.dispose();
    }
  }

  Future<void> _share(BuildContext context) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final bytes = await _renderPng();
      await SharePlus.instance.share(
        ShareParams(
          title: label,
          text: data,
          files: [XFile.fromData(bytes, mimeType: 'image/png')],
          fileNameOverrides: ['$fileName.png'],
        ),
      );
    } catch (_) {
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: strings.qrActionFailed,
        type: AppSnackBarType.error,
      );
    }
  }

  Future<void> _save(BuildContext context) async {
    final strings = AppLocalizations.of(context)!;
    try {
      await Gal.putImageBytes(await _renderPng(), name: fileName);
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: strings.qrSaved,
        type: AppSnackBarType.success,
      );
    } catch (_) {
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        message: strings.qrActionFailed,
        type: AppSnackBarType.error,
      );
    }
  }
}

class _QrGraphic extends StatelessWidget {
  const _QrGraphic({required this.data, required this.size});

  final String data;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
    ),
    child: QrImageView(
      data: data,
      version: QrVersions.auto,
      padding: EdgeInsets.zero,
      errorStateBuilder: (context, error) => Icon(
        Icons.qr_code_2_rounded,
        size: size * .55,
        color: Theme.of(context).colorScheme.error,
      ),
    ),
  );
}
