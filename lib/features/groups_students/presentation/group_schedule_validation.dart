import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';
import 'group_schedule_fields.dart';

String? validateGroupSlots(
  AppLocalizations strings,
  List<GroupSlotDraft> slots,
) {
  if (slots.isEmpty) return strings.groupSlotsRequired;
  if (slots.length > 14) return strings.groupSlotsLimit;
  for (final slot in slots) {
    if (slot.durationMinutes < 15 ||
        slot.durationMinutes > 480 ||
        slot.startMinutes + slot.durationMinutes > 1440) {
      return strings.groupSlotDurationRange;
    }
  }
  final byDay = <Weekday, List<GroupSlotDraft>>{};
  for (final slot in slots) {
    byDay.putIfAbsent(slot.day, () => []).add(slot);
  }
  for (final daySlots in byDay.values) {
    daySlots.sort(
      (left, right) => left.startMinutes.compareTo(right.startMinutes),
    );
    for (var index = 1; index < daySlots.length; index++) {
      if (daySlots[index].startMinutes <
          daySlots[index - 1].startMinutes +
              daySlots[index - 1].durationMinutes) {
        return strings.groupSlotOverlap;
      }
    }
  }
  return null;
}
