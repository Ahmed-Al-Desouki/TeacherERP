import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/widgets/app_text_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/user_profile.dart';

class ProfileCompletionFields extends StatelessWidget {
  const ProfileCompletionFields({
    super.key,
    required this.profile,
    required this.completionPercentage,
    required this.phoneController,
    required this.guardianNameController,
    required this.guardianPhoneController,
    required this.gender,
    required this.relation,
    required this.dateOfBirth,
    required this.onGenderChanged,
    required this.onRelationChanged,
    required this.onDateSelected,
    required this.onProgressChanged,
  });

  final UserProfile profile;
  final ValueListenable<int> completionPercentage;
  final TextEditingController phoneController;
  final TextEditingController guardianNameController;
  final TextEditingController guardianPhoneController;
  final String? gender;
  final String? relation;
  final DateTime? dateOfBirth;
  final ValueChanged<String?> onGenderChanged;
  final ValueChanged<String?> onRelationChanged;
  final ValueChanged<DateTime?> onDateSelected;
  final VoidCallback onProgressChanged;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final relations = <String, String>{
      'Father': strings.profileRelationFather,
      'Mother': strings.profileRelationMother,
      'Brother': strings.profileRelationBrother,
      'Sister': strings.profileRelationSister,
      'Uncle': strings.profileRelationUncle,
      'Aunt': strings.profileRelationAunt,
      'Grandfather': strings.profileRelationGrandfather,
      'Grandmother': strings.profileRelationGrandmother,
      'Other': strings.profileRelationOther,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ValueListenableBuilder<int>(
          valueListenable: completionPercentage,
          builder: (context, progress, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      strings.profileCompletionProgress,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: Text(
                      '$progress%',
                      key: ValueKey(progress),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: progress == 100
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(end: progress / 100),
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 320),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) =>
                      LinearProgressIndicator(value: value, minHeight: 7),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          initialValue: profile.fullName,
          enabled: false,
          decoration: InputDecoration(
            labelText: strings.fullName,
            prefixIcon: const Icon(Icons.person_outline_rounded),
          ),
        ),
        const SizedBox(height: 14),
        TextFormField(
          initialValue: profile.email,
          enabled: false,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: strings.email,
            prefixIcon: const Icon(Icons.email_outlined),
          ),
        ),
        const SizedBox(height: 14),
        AppTextField(
          label: strings.profilePhoneLabel,
          controller: phoneController,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          prefixIcon: Icons.phone_iphone_rounded,
          maxLength: 11,
          inputFormatters: _phoneInputFormatters(),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) => _validEgyptianPhone(value ?? '')
              ? null
              : strings.profileInvalidPhone,
          onChanged: (_) => onProgressChanged(),
        ),
        const SizedBox(height: 14),
        AppTextField(
          label: strings.profileGuardianName,
          controller: guardianNameController,
          textInputAction: TextInputAction.next,
          prefixIcon: Icons.person_outline_rounded,
          maxLength: 100,
          validator: (value) {
            final name = value?.trim() ?? '';
            return name.length < 2 || name.length > 100
                ? strings.fieldRequired
                : null;
          },
          onChanged: (_) => onProgressChanged(),
        ),
        const SizedBox(height: 14),
        AppTextField(
          label: strings.profileGuardianPhone,
          controller: guardianPhoneController,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          prefixIcon: Icons.phone_outlined,
          maxLength: 11,
          inputFormatters: _phoneInputFormatters(),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) {
            final phone = value ?? '';
            if (!_validEgyptianPhone(phone)) return strings.profileInvalidPhone;
            if (_normalizedPhone(phone) ==
                _normalizedPhone(phoneController.text)) {
              return strings.profileGuardianPhoneMustDiffer;
            }
            return null;
          },
          onChanged: (_) => onProgressChanged(),
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(
          initialValue: relation,
          decoration: InputDecoration(
            labelText: strings.profileGuardianRelation,
            prefixIcon: const Icon(Icons.family_restroom_rounded),
          ),
          items: relations.entries
              .map(
                (entry) => DropdownMenuItem(
                  value: entry.key,
                  child: Text(entry.value),
                ),
              )
              .toList(growable: false),
          onChanged: onRelationChanged,
          validator: (value) => value == null ? strings.fieldRequired : null,
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(
          initialValue: gender,
          decoration: InputDecoration(
            labelText: strings.profileGender,
            prefixIcon: const Icon(Icons.wc_rounded),
          ),
          items: [
            DropdownMenuItem(value: 'Male', child: Text(strings.profileMale)),
            DropdownMenuItem(
              value: 'Female',
              child: Text(strings.profileFemale),
            ),
          ],
          onChanged: onGenderChanged,
        ),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          onPressed: () => _chooseDate(context, strings),
          icon: const Icon(Icons.calendar_month_outlined),
          label: Text(
            dateOfBirth == null
                ? strings.profileDateOfBirth
                : MaterialLocalizations.of(
                    context,
                  ).formatMediumDate(dateOfBirth!),
          ),
        ),
      ],
    );
  }

  Future<void> _chooseDate(
    BuildContext context,
    AppLocalizations strings,
  ) async {
    final today = DateUtils.dateOnly(DateTime.now().toUtc());
    final selected = await showDatePicker(
      context: context,
      initialDate:
          dateOfBirth ?? DateTime(today.year - 18, today.month, today.day),
      firstDate: DateTime(today.year - 100, today.month, today.day),
      lastDate: today,
      helpText: strings.profileDateOfBirth,
    );
    if (selected != null) onDateSelected(selected);
  }

  bool _validEgyptianPhone(String value) =>
      ProfileCompletionInputRules.isValidEgyptianPhone(value);

  String _normalizedPhone(String value) =>
      ProfileCompletionInputRules.normalizeEgyptianPhone(value);

  List<TextInputFormatter> _phoneInputFormatters() => [
    FilteringTextInputFormatter.allow(RegExp(r'[0-9٠-٩۰-۹]')),
    LengthLimitingTextInputFormatter(11),
  ];
}

abstract final class ProfileCompletionInputRules {
  static bool isValidEgyptianPhone(String value) => RegExp(
    r'^(?:\+20|0020|20|0)(1[0125][0-9]{8})$',
  ).hasMatch(_cleanPhone(value));

  static String normalizeEgyptianPhone(String value) =>
      _cleanPhone(value).replaceFirst(RegExp(r'^(?:\+20|0020|20|0)'), '+20');

  static String _cleanPhone(String value) => value
      .replaceAll(RegExp(r'[\s\-()]'), '')
      .replaceAllMapped(RegExp(r'[٠-٩۰-۹]'), (match) {
        final code = match[0]!.codeUnitAt(0);
        final digit = code >= 0x06f0 ? code - 0x06f0 : code - 0x0660;
        return digit.toString();
      });
}
