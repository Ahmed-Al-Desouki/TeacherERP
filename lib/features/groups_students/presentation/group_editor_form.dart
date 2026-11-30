import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../features/workspace/domain/workspace_models.dart';
import '../../../features/workspace/domain/workspace_repository.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';
import 'group_general_fields.dart';
import 'group_editor_validation.dart';
import 'group_action_error.dart';
import 'group_schedule_fields.dart';
import 'group_schedule_validation.dart';
import 'groups_students_cubit.dart';

class GroupEditorForm extends StatefulWidget {
  const GroupEditorForm({
    super.key,
    required this.group,
    required this.scheduleOnly,
  });

  final GroupProfile? group;
  final bool scheduleOnly;

  @override
  State<GroupEditorForm> createState() => _GroupEditorFormState();
}

class _GroupEditorFormState extends State<GroupEditorForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.group?.name ?? '');
  late final _room = TextEditingController(text: widget.group?.room ?? '');
  late final _capacity = TextEditingController(
    text: widget.group?.capacity?.toString() ?? '',
  );
  late final _perSession = TextEditingController(
    text: widget.group?.perSessionPrice?.toString() ?? '',
  );
  late final _monthly = TextEditingController(
    text: widget.group?.monthlyPrice?.toString() ?? '',
  );
  late final _whatsapp = TextEditingController(
    text: widget.group?.whatsAppGroupLink ?? '',
  );
  late Future<List<CenterWorkspace>> _centersFuture;
  late EducationStage? _stage =
      widget.group?.grade?.stage ??
      (widget.group == null ? EducationStage.primary : null);
  late int? _gradeNumber =
      widget.group?.grade?.number ?? (widget.group == null ? 1 : null);
  late String? _centerId = widget.group?.centerId;
  late bool _isActive = widget.group?.isActive ?? true;
  late final List<GroupSlotDraft> _slots =
      widget.group?.slots.map(GroupSlotDraft.fromSlot).toList() ??
      [
        GroupSlotDraft(
          day: Weekday.saturday,
          startMinutes: 18 * 60,
          durationMinutes: 60,
        ),
      ];
  DateTime? _effectiveFrom;

  @override
  void initState() {
    super.initState();
    _centersFuture = widget.scheduleOnly
        ? Future.value(const <CenterWorkspace>[])
        : getIt<WorkspaceRepository>().loadCenters();
  }

  @override
  void dispose() {
    _name.dispose();
    _room.dispose();
    _capacity.dispose();
    _perSession.dispose();
    _monthly.dispose();
    _whatsapp.dispose();
    for (final slot in _slots) {
      slot.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return FutureBuilder<List<CenterWorkspace>>(
      future: _centersFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const AppLoadingState();
        }
        if (snapshot.hasError) {
          return AppErrorState(
            message: strings.authGenericError,
            retryLabel: strings.workspaceRetry,
            onRetry: () => setState(
              () => _centersFuture = getIt<WorkspaceRepository>().loadCenters(),
            ),
          );
        }
        return Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 28),
            children: [
              if (!widget.scheduleOnly) ...[
                if (snapshot.data?.isEmpty ?? true)
                  AppCard(
                    child: Column(
                      children: [
                        Text(strings.groupNoCenters),
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          onPressed: () async {
                            await context.push(AppRouter.kCenters);
                            if (mounted) {
                              setState(
                                () => _centersFuture =
                                    getIt<WorkspaceRepository>().loadCenters(),
                              );
                            }
                          },
                          icon: const Icon(Icons.apartment_outlined),
                          label: Text(strings.groupOpenCenters),
                        ),
                      ],
                    ),
                  )
                else
                  GroupGeneralFields(
                    centers: snapshot.data!,
                    name: _name,
                    room: _room,
                    capacity: _capacity,
                    perSessionPrice: _perSession,
                    monthlyPrice: _monthly,
                    whatsapp: _whatsapp,
                    stage: _stage,
                    gradeNumber: _gradeNumber,
                    centerId: _centerId,
                    onStageChanged: (value) => setState(() {
                      _stage = value;
                      _gradeNumber = value == null ? null : 1;
                    }),
                    onGradeChanged: (value) =>
                        setState(() => _gradeNumber = value),
                    onCenterChanged: (value) =>
                        setState(() => _centerId = value),
                    validateCapacity: (value) =>
                        validateGroupCapacity(strings, value),
                    validatePrice: (value) =>
                        validateGroupPrice(strings, value),
                    validateLink: (value) => validateGroupLink(strings, value),
                  ),
                const SizedBox(height: 14),
              ],
              GroupScheduleFields(
                slots: _slots,
                scheduleOnly: widget.scheduleOnly,
                effectiveFrom: _effectiveFrom,
                onPickDate: () async {
                  final date = await pickScheduleEffectiveDate(
                    context,
                    _effectiveFrom,
                  );
                  if (date != null && mounted) {
                    setState(() => _effectiveFrom = date);
                  }
                },
                onChanged: () => setState(() {}),
                onAdd: () => setState(
                  () => _slots.add(
                    GroupSlotDraft(
                      day: Weekday.saturday,
                      startMinutes: 19 * 60,
                      durationMinutes: 60,
                    ),
                  ),
                ),
                onRemove: _removeSlot,
              ),
              if (widget.group != null && !widget.scheduleOnly)
                SwitchListTile.adaptive(
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 12,
                  ),
                  title: Text(strings.groupArchiveToggle),
                  subtitle: Text(
                    _isActive ? strings.groupActive : strings.groupArchived,
                  ),
                  value: _isActive,
                  onChanged: (value) => setState(() => _isActive = value),
                ),
              const SizedBox(height: 18),
              BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
                builder: (context, state) {
                  final noCenters =
                      !widget.scheduleOnly && (snapshot.data?.isEmpty ?? true);
                  return AppButton(
                    label: strings.workspaceSave,
                    icon: Icons.save_outlined,
                    isExpanded: true,
                    isLoading: state.actionStatus == FeatureActionStatus.saving,
                    onPressed:
                        state.actionStatus == FeatureActionStatus.saving ||
                            noCenters
                        ? null
                        : _save,
                  );
                },
              ),
              const GroupActionError(),
            ],
          ),
        );
      },
    );
  }

  Future<void> _save({bool confirmRoomConflicts = false}) async {
    final strings = AppLocalizations.of(context)!;
    if (_formKey.currentState?.validate() != true) return;
    final scheduleError = validateGroupSlots(strings, _slots);
    if (scheduleError != null) {
      showAppSnackBar(
        context,
        message: scheduleError,
        type: AppSnackBarType.warning,
      );
      return;
    }
    final cubit = context.read<GroupsStudentsCubit>();
    final saved = widget.scheduleOnly
        ? await cubit.saveSchedule(
            widget.group!.id,
            _slots.map((slot) => slot.toModel()).toList(),
            effectiveFrom: _effectiveFrom,
            confirmRoomConflicts: confirmRoomConflicts,
          )
        : await cubit.saveGroup(
            createGroupWriteRequest(
              name: _name.text,
              stage: _stage!,
              gradeNumber: _gradeNumber!,
              centerId: _centerId,
              room: _room.text,
              capacity: _capacity.text,
              whatsAppGroupLink: _whatsapp.text,
              slots: _slots.map((slot) => slot.toModel()).toList(),
              perSessionPrice: _perSession.text,
              monthlyPrice: _monthly.text,
            ),
            groupId: widget.group?.id,
            isActive: _isActive,
            confirmRoomConflicts: confirmRoomConflicts,
          );
    if (!mounted) return;
    if (!saved &&
        cubit.state.errorCode == GroupsStudentsCubit.roomConflictErrorCode &&
        !confirmRoomConflicts) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(strings.groupRoomConflict),
          content: Text(cubit.state.errorMessage ?? strings.groupRoomConflict),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(strings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(strings.groupRoomConflictConfirm),
            ),
          ],
        ),
      );
      if (proceed == true && mounted) await _save(confirmRoomConflicts: true);
      return;
    }
    if (!saved) return;
    showAppSnackBar(
      context,
      message: strings.groupSaved,
      type: AppSnackBarType.success,
    );
    Navigator.of(context).pop(true);
  }

  void _removeSlot(int index) {
    final removed = _slots[index];
    setState(() => _slots.remove(removed));
    WidgetsBinding.instance.addPostFrameCallback((_) => removed.dispose());
  }
}
