import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:gal/gal.dart';
import 'package:smart_teacher_erp/core/storage/secure_storage_helper.dart';
import 'package:qr_flutter/qr_flutter.dart';

abstract final class TeacherRequestQrSaver {
  static Future<void> save(
    BuildContext context,
    String token, {
    bool automatic = false,
  }) async {
    if (automatic &&
        await SecureStorageHelper.isPendingTeacherRequestQrImageSaved(token)) {
      return;
    }

    try {
      const imageSize = 1024.0;
      const quietZone = 40.0;
      final painter = QrPainter(
        data: token,
        version: QrVersions.auto,
        eyeStyle: const QrEyeStyle(
          eyeShape: QrEyeShape.square,
          color: Color(0xFF1E3A8A),
        ),
        dataModuleStyle: const QrDataModuleStyle(
          dataModuleShape: QrDataModuleShape.square,
          color: Color(0xFF0F172A),
        ),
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
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (byteData == null) throw StateError('Could not render QR image.');

      await Gal.putImageBytes(
        byteData.buffer.asUint8List(
          byteData.offsetInBytes,
          byteData.lengthInBytes,
        ),
        name: 'teacher-activation-qr',
        album: 'Smart Teacher ERP',
      );
      await SecureStorageHelper.markPendingTeacherRequestQrImageSaved(token);
      if (context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(content: Text('تم تنزيل صورة رمز QR وحفظها في الصور')),
          );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('تعذر حفظ الصورة. يمكنك المحاولة مرة أخرى من زر التنزيل.'),
            ),
          );
      }
    }
  }
}
