import 'package:flutter/material.dart';

import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../features/workspace/domain/workspace_models.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';

class GroupGeneralFields extends StatelessWidget {
  const GroupGeneralFields({
    super.key,
    required this.centers,
    required this.name,
    required this.room,
    required this.capacity,
    required this.perSessionPrice,
    required this.monthlyPrice,
    required this.whatsapp,
    required this.stage,
    required this.gradeNumber,
    required this.centerId,
    required this.onStageChanged,
    required this.onGradeChanged,
    required this.onCenterChanged,
    required this.validateCapacity,
    required this.validatePrice,
    required this.validateLink,
  });

  final List<CenterWorkspace> centers;
  final TextEditingController name;
  final TextEditingController room;
  final TextEditingController capacity;
  final TextEditingController perSessionPrice;
  final TextEditingController monthlyPrice;
  final TextEditingController whatsapp;
  final EducationStage? stage;
  final int? gradeNumber;
  final String? centerId;
  final ValueChanged<EducationStage?> onStageChanged;
  final ValueChanged<int?> onGradeChanged;
  final ValueChanged<String?> onCenterChanged;
  final String? Function(String?) validateCapacity;
  final String? Function(String?) validatePrice;
  final String? Function(String?) validateLink;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        children: [
          AppTextField(
            controller: name,
            label: strings.groupName,
            prefixIcon: Icons.groups_outlined,
            maxLength: 150,
            validator: (value) => (value?.trim().isEmpty ?? true)
                ? strings.groupNameRequired
                : null,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _stageDropdown(strings)),
              const SizedBox(width: 10),
              Expanded(child: _gradeNumberDropdown(strings)),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: centers.any((center) => center.id == centerId)
                ? centerId
                : null,
            decoration: InputDecoration(labelText: strings.groupCenter),
            items: [
              for (final center in centers)
                DropdownMenuItem(value: center.id, child: Text(center.name)),
            ],
            validator: (value) =>
                value == null ? strings.groupCenterRequired : null,
            onChanged: onCenterChanged,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: room,
                  label: strings.groupRoom,
                  maxLength: 50,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppTextField(
                  controller: capacity,
                  label: strings.groupCapacity,
                  keyboardType: TextInputType.number,
                  validator: validateCapacity,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: perSessionPrice,
                  label: strings.groupPerSessionPrice,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: validatePrice,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppTextField(
                  controller: monthlyPrice,
                  label: strings.groupMonthlyPrice,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: validatePrice,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AppTextField(
            controller: whatsapp,
            label: strings.groupWhatsapp,
            maxLength: 500,
            keyboardType: TextInputType.url,
            validator: validateLink,
          ),
        ],
      ),
    );
  }

  Widget _stageDropdown(AppLocalizations strings) =>
      DropdownButtonFormField<EducationStage>(
        initialValue: stage,
        decoration: InputDecoration(labelText: strings.groupStage),
        items: [
          for (final item in EducationStage.values)
            DropdownMenuItem(
              value: item,
              child: Text(_stageLabel(strings, item)),
            ),
        ],
        validator: (value) => value == null ? strings.groupGradeRequired : null,
        onChanged: onStageChanged,
      );

  Widget _gradeNumberDropdown(AppLocalizations strings) =>
      DropdownButtonFormField<int>(
        initialValue: gradeNumber,
        decoration: InputDecoration(labelText: strings.groupGradeNumber),
        items: [
          for (
            var number = 1;
            number <= (stage == EducationStage.primary ? 6 : 3);
            number++
          )
            DropdownMenuItem(value: number, child: Text('$number')),
        ],
        validator: (value) => value == null ? strings.groupGradeRequired : null,
        onChanged: stage == null ? null : onGradeChanged,
      );
}

String _stageLabel(AppLocalizations strings, EducationStage stage) =>
    switch (stage) {
      EducationStage.primary => strings.stagePrimary,
      EducationStage.preparatory => strings.stagePreparatory,
      EducationStage.secondary => strings.stageSecondary,
    };
