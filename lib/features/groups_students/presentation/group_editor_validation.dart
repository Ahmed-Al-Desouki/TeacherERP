import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';

String? validateGroupCapacity(AppLocalizations strings, String? value) {
  if (value?.trim().isEmpty ?? true) return null;
  final parsed = int.tryParse(value!.trim());
  return parsed == null || parsed < 1 || parsed > 500
      ? strings.groupCapacityRange
      : null;
}

String? validateGroupPrice(AppLocalizations strings, String? value) {
  if (value?.trim().isEmpty ?? true) return null;
  final parsed = double.tryParse(value!.trim());
  final decimals = value.trim().split('.').elementAtOrNull(1)?.length ?? 0;
  return parsed == null ||
          parsed < 0 ||
          parsed > 9999999999999999.99 ||
          decimals > 2
      ? strings.groupPriceInvalid
      : null;
}

String? validateGroupLink(AppLocalizations strings, String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return null;
  final uri = Uri.tryParse(text);
  return uri == null ||
          !uri.isAbsolute ||
          uri.host.isEmpty ||
          (uri.scheme != 'http' && uri.scheme != 'https')
      ? strings.groupWhatsappInvalid
      : null;
}

Future<DateTime?> pickScheduleEffectiveDate(
  BuildContext context,
  DateTime? current,
) {
  final now = DateTime.now();
  return showDatePicker(
    context: context,
    initialDate: current ?? now,
    firstDate: DateTime(now.year - 1),
    lastDate: DateTime(now.year + 5),
  );
}

GroupWriteRequest createGroupWriteRequest({
  required String name,
  required EducationStage stage,
  required int gradeNumber,
  required String? centerId,
  required String room,
  required String capacity,
  required String whatsAppGroupLink,
  required List<GroupSlot> slots,
  required String perSessionPrice,
  required String monthlyPrice,
}) => GroupWriteRequest(
  name: name,
  grade: SchoolGrade(stage: stage, number: gradeNumber),
  centerId: centerId ?? '',
  room: room,
  capacity: int.tryParse(capacity.trim()),
  whatsAppGroupLink: whatsAppGroupLink,
  slots: slots,
  perSessionPrice: double.tryParse(perSessionPrice.trim()),
  monthlyPrice: double.tryParse(monthlyPrice.trim()),
);
