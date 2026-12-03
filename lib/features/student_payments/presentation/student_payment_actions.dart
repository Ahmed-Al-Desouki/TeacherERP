import 'dart:math';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/features/student_payments/domain/student_payment_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'student_payment_cubit.dart';

class StudentPaymentActions {
  const StudentPaymentActions._();

  static const _maxReceiptBytes = 10 * 1024 * 1024;

  static Future<ImageSource?> showReceiptSources(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(l10n.studentPaymentCamera),
              onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.studentPaymentGallery),
              onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
  }

  static Future<XFile?> pickReceipt({
    required BuildContext context,
    required ImagePicker picker,
    required ImageSource source,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final image = await picker.pickImage(source: source);
      if (image == null) return null;
      final name = image.name.toLowerCase();
      final validExtension = [
        '.jpg',
        '.jpeg',
        '.png',
        '.webp',
      ].any(name.endsWith);
      if (!validExtension || await image.length() > _maxReceiptBytes) {
        if (!context.mounted) return null;
        showAppSnackBar(
          context,
          message: validExtension
              ? l10n.studentPaymentReceiptTooLarge
              : l10n.studentPaymentReceiptInvalid,
          type: AppSnackBarType.error,
        );
        return null;
      }
      return image;
    } catch (_) {
      if (!context.mounted) return null;
      showAppSnackBar(
        context,
        message: l10n.authGenericError,
        type: AppSnackBarType.error,
      );
      return null;
    }
  }

  static String newIdempotencyKey() {
    final random = Random.secure();
    return List.generate(
      4,
      (_) => random.nextInt(1 << 32).toRadixString(16).padLeft(8, '0'),
    ).join();
  }

  static Future<void> submitReceipt({
    required StudentPaymentCubit cubit,
    required StudentPaymentDetails details,
    required XFile receipt,
    required String type,
    required double amount,
  }) => cubit.submitReceipt(
    sessionId: details.options.sessionId,
    type: type,
    amount: amount,
    filePath: receipt.path,
    fileName: receipt.name,
  );
}
