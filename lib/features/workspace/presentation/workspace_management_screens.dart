import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/networking/api_constants.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_qr_code.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import '../../attendance/domain/attendance_qr_payload.dart';
import '../domain/workspace_models.dart';
import 'attendance_center_geofence_summary.dart';
import 'assistant_center_assignment_sheet.dart';
import 'workspace_management_cubit.dart';

class WorkspaceTeacherSettingsScreen extends StatelessWidget {
  const WorkspaceTeacherSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        title: Text(strings.workspaceSettingsTitle),
        leading: const BackButton(),
      ),
      body: BlocBuilder<WorkspaceManagementCubit, WorkspaceManagementState>(
        builder: (context, state) {
          final cubit = context.read<WorkspaceManagementCubit>();
          if (state.settings == null &&
              state.status == WorkspaceManagementStatus.loading) {
            return const AppLoadingState();
          }
          if (state.settings == null &&
              state.status == WorkspaceManagementStatus.failure) {
            return AppErrorState(
              title: strings.workspaceSettingsTitle,
              message: state.errorMessage ?? '',
              retryLabel: strings.workspaceRetry,
              onRetry: cubit.loadTeacherSettings,
            );
          }
          final settings = state.settings;
          if (settings == null) return const AppLoadingState();
          return _TeacherSettingsForm(
            key: ValueKey(settings.hashCode),
            settings: settings,
            saving: state.busyAction == 'teacherSettings',
            errorMessage: state.errorMessage,
          );
        },
      ),
    );
  }
}

class _TeacherSettingsForm extends StatefulWidget {
  const _TeacherSettingsForm({
    super.key,
    required this.settings,
    required this.saving,
    required this.errorMessage,
  });

  final TeacherWorkspaceSettings settings;
  final bool saving;
  final String? errorMessage;

  @override
  State<_TeacherSettingsForm> createState() => _TeacherSettingsFormState();
}

class _TeacherSettingsFormState extends State<_TeacherSettingsForm> {
  late bool _listed = widget.settings.isListedInSearch;
  late bool _approveJoins = widget.settings.autoApproveJoinRequests;
  late bool _approveAdmins = widget.settings.autoApproveGroupAdminChanges;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
      children: [
        _IntroCard(
          icon: Icons.tune_rounded,
          title: strings.workspaceSettingsTitle,
          description: strings.moreWorkspaceSettingsSubtitle,
        ),
        const SizedBox(height: 14),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              SwitchListTile.adaptive(
                value: _listed,
                onChanged: widget.saving
                    ? null
                    : (value) => setState(() => _listed = value),
                secondary: const _IconBadge(icon: Icons.search_rounded),
                title: Text(strings.workspaceListedInSearch),
              ),
              const Divider(height: 1, indent: 16, endIndent: 16),
              SwitchListTile.adaptive(
                value: _approveJoins,
                onChanged: widget.saving
                    ? null
                    : (value) => setState(() => _approveJoins = value),
                secondary: const _IconBadge(icon: Icons.person_add_alt_1),
                title: Text(strings.workspaceAutoApproveJoins),
              ),
              const Divider(height: 1, indent: 16, endIndent: 16),
              SwitchListTile.adaptive(
                value: _approveAdmins,
                onChanged: widget.saving
                    ? null
                    : (value) => setState(() => _approveAdmins = value),
                secondary: const _IconBadge(icon: Icons.groups_2_outlined),
                title: Text(strings.workspaceAutoApproveGroupAdmins),
              ),
            ],
          ),
        ),
        if (widget.errorMessage != null) ...[
          const SizedBox(height: 12),
          _InlineError(message: widget.errorMessage!),
        ],
        const SizedBox(height: 18),
        AppButton(
          label: strings.workspaceSave,
          icon: Icons.save_outlined,
          isExpanded: true,
          isLoading: widget.saving,
          onPressed: widget.saving ? null : _save,
        ),
      ],
    );
  }

  Future<void> _save() async {
    final strings = AppLocalizations.of(context)!;
    await context.read<WorkspaceManagementCubit>().saveTeacherSettings(
      TeacherWorkspaceSettings(
        isListedInSearch: _listed,
        autoApproveJoinRequests: _approveJoins,
        autoApproveGroupAdminChanges: _approveAdmins,
      ),
    );
    if (mounted &&
        context.read<WorkspaceManagementCubit>().state.errorMessage == null) {
      showAppSnackBar(
        context,
        message: strings.workspaceSaved,
        type: AppSnackBarType.success,
      );
    }
  }
}

class AssistantTeamScreen extends StatelessWidget {
  const AssistantTeamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        title: Text(strings.teamTitle),
        leading: const BackButton(),
        actions: [
          IconButton(
            tooltip: strings.workspaceRetry,
            onPressed: context.read<WorkspaceManagementCubit>().loadAssistants,
            icon: const Icon(Icons.refresh_rounded),
          ),
          IconButton(
            tooltip: strings.teamAddAssistant,
            onPressed: () => _showCreateAssistant(context),
            icon: const Icon(Icons.person_add_alt_1_rounded),
          ),
        ],
      ),
      body: BlocBuilder<WorkspaceManagementCubit, WorkspaceManagementState>(
        builder: (context, state) {
          final cubit = context.read<WorkspaceManagementCubit>();
          if (state.assistants.isEmpty &&
              state.status == WorkspaceManagementStatus.loading) {
            return const AppLoadingState();
          }
          if (state.assistants.isEmpty &&
              state.status == WorkspaceManagementStatus.failure) {
            return AppErrorState(
              title: strings.teamTitle,
              message: state.errorMessage ?? '',
              retryLabel: strings.workspaceRetry,
              onRetry: cubit.loadAssistants,
            );
          }
          return RefreshIndicator(
            onRefresh: cubit.loadAssistants,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
              children: [
                _IntroCard(
                  icon: Icons.school_rounded,
                  title: strings.teamTitle,
                  description: strings.moreAssistantTeamSubtitle,
                ),
                const SizedBox(height: 14),
                if (state.errorMessage != null) ...[
                  _InlineError(message: state.errorMessage!),
                  const SizedBox(height: 12),
                ],
                if (state.assistants.isEmpty)
                  AppCard(
                    child: AppEmptyState(
                      title: strings.teamEmpty,
                      icon: Icons.groups_2_outlined,
                      actionLabel: strings.teamAddAssistant,
                      onAction: () => _showCreateAssistant(context),
                    ),
                  )
                else
                  for (final member in state.assistants) ...[
                    _AssistantCard(
                      member: member,
                      centers: state.centers,
                      busy: state.busyAction != null,
                      onMenu: () => _showAssistantActions(context, member),
                      onManageCenters: () => _showAssistantCenterAssignment(
                        context,
                        member,
                        state.centers,
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _showCreateAssistant(BuildContext context) async {
    final strings = AppLocalizations.of(context)!;
    final values = await showDialog<({String fullName, String email})>(
      context: context,
      builder: (dialogContext) => const _AssistantCreateDialog(),
    );
    if (values == null || !context.mounted) return;
    final cubit = context.read<WorkspaceManagementCubit>();
    await cubit.createAssistant(fullName: values.fullName, email: values.email);
    if (!context.mounted) return;
    final result = cubit.state.createdAssistant;
    if (result != null && cubit.state.errorMessage == null) {
      showAppSnackBar(
        context,
        message: result.isExistingAccount
            ? strings.teamExistingAccount
            : strings.teamCreated,
        type: AppSnackBarType.success,
      );
    }
  }

  Future<void> _showAssistantActions(
    BuildContext context,
    AssistantTeamMember member,
  ) async {
    final strings = AppLocalizations.of(context)!;
    final action = await showModalBottomSheet<_AssistantAction>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.mark_email_unread_outlined),
              title: Text(strings.teamResendWelcome),
              onTap: () => Navigator.pop(context, _AssistantAction.resend),
            ),
            ListTile(
              leading: Icon(
                member.isSuspended
                    ? Icons.check_circle_outline
                    : Icons.pause_circle_outline,
              ),
              title: Text(
                member.isSuspended ? strings.teamActivate : strings.teamSuspend,
              ),
              onTap: () =>
                  Navigator.pop(context, _AssistantAction.toggleStatus),
            ),
            ListTile(
              leading: const Icon(Icons.account_balance_wallet_outlined),
              title: Text(
                '${strings.teamFinancialDelegation}: ${member.hasFinancialDelegation ? strings.teamActive : strings.teamNotDelegated}',
              ),
              onTap: () =>
                  Navigator.pop(context, _AssistantAction.toggleDelegation),
            ),
            ListTile(
              leading: Icon(
                Icons.delete_outline,
                color: Theme.of(context).colorScheme.error,
              ),
              title: Text(strings.teamRemove),
              onTap: () => Navigator.pop(context, _AssistantAction.remove),
            ),
          ],
        ),
      ),
    );
    if (action == null || !context.mounted) return;
    final cubit = context.read<WorkspaceManagementCubit>();
    if (action == _AssistantAction.remove) {
      final confirmed = await _confirm(
        context,
        strings.teamRemove,
        strings.teamRemoveConfirm,
        strings.teamRemove,
      );
      if (!confirmed || !context.mounted) return;
      await cubit.removeAssistant(member.userId);
    } else if (action == _AssistantAction.resend) {
      await cubit.resendWelcome(member.userId);
    } else if (action == _AssistantAction.toggleStatus) {
      await cubit.setSuspended(member.userId, suspended: !member.isSuspended);
    } else {
      await cubit.setFinancialDelegation(
        member.userId,
        granted: !member.hasFinancialDelegation,
      );
    }
    if (context.mounted && cubit.state.errorMessage == null) {
      showAppSnackBar(
        context,
        message: strings.teamActionSuccess,
        type: AppSnackBarType.success,
      );
    }
  }

  Future<void> _showAssistantCenterAssignment(
    BuildContext context,
    AssistantTeamMember member,
    List<CenterWorkspace> centers,
  ) async {
    final strings = AppLocalizations.of(context)!;
    final cubit = context.read<WorkspaceManagementCubit>();
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => AssistantCenterAssignmentSheet(
        member: member,
        centers: centers,
        onSave: (centerIds) =>
            cubit.setAssistantCenters(member.userId, centerIds),
      ),
    );
    if (saved == true && context.mounted) {
      showAppSnackBar(
        context,
        message: strings.assistantCentersSaved,
        type: AppSnackBarType.success,
      );
    }
  }

  Future<bool> _confirm(
    BuildContext context,
    String title,
    String body,
    String confirmLabel,
  ) async =>
      await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(AppLocalizations.of(context)!.teamCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(confirmLabel),
            ),
          ],
        ),
      ) ??
      false;
}

enum _AssistantAction { resend, toggleStatus, toggleDelegation, remove }

class _AssistantCreateDialog extends StatefulWidget {
  const _AssistantCreateDialog();

  @override
  State<_AssistantCreateDialog> createState() => _AssistantCreateDialogState();
}

class _AssistantCreateDialogState extends State<_AssistantCreateDialog> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.teamAddAssistant),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(
                controller: _name,
                label: strings.teamFullName,
                prefixIcon: Icons.person_outline,
                textInputAction: TextInputAction.next,
                maxLength: 100,
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.length < 2) return strings.fieldRequired;
                  if (text.length > 100) return strings.fieldRequired;
                  return null;
                },
              ),
              const SizedBox(height: 12),
              AppTextField(
                controller: _email,
                label: strings.teamEmail,
                prefixIcon: Icons.alternate_email_rounded,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                maxLength: 256,
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text)) {
                    return strings.invalidEmail;
                  }
                  return null;
                },
                onFieldSubmitted: (_) => _submit(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.teamCancel),
        ),
        FilledButton.icon(
          onPressed: _submit,
          icon: const Icon(Icons.send_rounded),
          label: Text(strings.teamCreate),
        ),
      ],
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;
    Navigator.pop(context, (fullName: _name.text, email: _email.text));
  }
}

class _AssistantCard extends StatelessWidget {
  const _AssistantCard({
    required this.member,
    required this.centers,
    required this.busy,
    required this.onMenu,
    required this.onManageCenters,
  });

  final AssistantTeamMember member;
  final List<CenterWorkspace> centers;
  final bool busy;
  final VoidCallback onMenu;
  final VoidCallback onManageCenters;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isSuspended = member.isSuspended;
    final statusLabel = isSuspended
        ? strings.teamSuspended
        : member.isActivated
        ? strings.teamActive
        : strings.teamPendingActivation;
    final statusColor = isSuspended
        ? theme.colorScheme.error
        : member.isActivated
        ? AppColors.success
        : AppColors.warningAccent;
    final assignedCenters = centers
        .where((center) => member.centerIds.contains(center.id))
        .take(2)
        .toList(growable: false);
    final additionalCenterCount =
        member.centerIds.length - assignedCenters.length;
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _IconBadge(icon: Icons.person_outline_rounded, size: 42),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member.fullName, style: theme.textTheme.titleMedium),
                const SizedBox(height: 3),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      member.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 9),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _StatusPill(
                      icon: isSuspended
                          ? Icons.pause_circle_outline
                          : member.isActivated
                          ? Icons.check_circle_outline
                          : Icons.schedule_rounded,
                      label: statusLabel,
                      color: statusColor,
                    ),
                    if (member.hasFinancialDelegation)
                      _StatusPill(
                        icon: Icons.account_balance_wallet_outlined,
                        label: strings.teamFinancialDelegation,
                        color: theme.colorScheme.secondary,
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    if (member.centerIds.isEmpty)
                      _StatusPill(
                        icon: Icons.location_off_outlined,
                        label: strings.teamNoAssignedCenters,
                        color: AppColors.warningAccent,
                      )
                    else ...[
                      for (final center in assignedCenters)
                        _StatusPill(
                          icon: Icons.apartment_rounded,
                          label: center.name,
                          color: theme.colorScheme.secondary,
                        ),
                      if (additionalCenterCount > 0)
                        _StatusPill(
                          icon: Icons.more_horiz_rounded,
                          label: strings.teamAdditionalCenters(
                            additionalCenterCount,
                          ),
                          color: theme.colorScheme.primary,
                        ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    onPressed: busy ? null : onManageCenters,
                    icon: const Icon(Icons.apartment_rounded, size: 18),
                    label: Text(strings.teamManageCenters),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: strings.teamTitle,
            onPressed: busy ? null : onMenu,
            icon: const Icon(Icons.more_vert_rounded),
          ),
        ],
      ),
    );
  }
}

class AttendanceSettingsScreen extends StatelessWidget {
  const AttendanceSettingsScreen({super.key, this.onManageCenters});

  final VoidCallback? onManageCenters;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        title: Text(strings.attendanceSettingsTitle),
        leading: const BackButton(),
      ),
      body: BlocBuilder<WorkspaceManagementCubit, WorkspaceManagementState>(
        builder: (context, state) {
          final cubit = context.read<WorkspaceManagementCubit>();
          if (state.attendance == null &&
              state.status == WorkspaceManagementStatus.loading) {
            return const AppLoadingState();
          }
          if (state.attendance == null &&
              state.status == WorkspaceManagementStatus.failure) {
            return AppErrorState(
              title: strings.attendanceSettingsTitle,
              message: state.errorMessage ?? '',
              retryLabel: strings.workspaceRetry,
              onRetry: cubit.loadAttendanceSettings,
            );
          }
          final settings = state.attendance;
          if (settings == null) return const AppLoadingState();
          return _AttendanceSettingsForm(
            key: ValueKey(settings.hashCode),
            settings: settings,
            centers: state.centers,
            centersErrorMessage: state.centersErrorMessage,
            busyAction: state.busyAction,
            errorMessage: state.errorMessage,
            onManageCenters: onManageCenters,
          );
        },
      ),
    );
  }
}

class _AttendanceSettingsForm extends StatefulWidget {
  const _AttendanceSettingsForm({
    super.key,
    required this.settings,
    required this.centers,
    required this.centersErrorMessage,
    required this.busyAction,
    required this.errorMessage,
    required this.onManageCenters,
  });

  final TeacherAttendanceSettings settings;
  final List<CenterWorkspace> centers;
  final String? centersErrorMessage;
  final String? busyAction;
  final String? errorMessage;
  final VoidCallback? onManageCenters;

  @override
  State<_AttendanceSettingsForm> createState() =>
      _AttendanceSettingsFormState();
}

class _AttendanceSettingsFormState extends State<_AttendanceSettingsForm> {
  late AttendanceMode _mode = widget.settings.mode;
  late bool _rejectMock = widget.settings.rejectMockLocations;
  late bool _autoRegister = widget.settings.autoRegisterOnScan;
  late bool _autoApproveAdmins = widget.settings.autoApproveGroupAdminScans;
  bool _showCode = false;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final busy = widget.busyAction != null;
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
      children: [
        _IntroCard(
          icon: Icons.event_available_rounded,
          title: strings.attendanceSettingsTitle,
          description: strings.moreAttendanceSettingsSubtitle,
        ),
        const SizedBox(height: 14),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                strings.attendanceMode,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<AttendanceMode>(
                initialValue: _mode,
                isExpanded: true,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.qr_code_2_rounded),
                ),
                items: [
                  DropdownMenuItem(
                    value: AttendanceMode.staticGlobalQr,
                    child: Text(strings.attendanceStaticQr),
                  ),
                  DropdownMenuItem(
                    value: AttendanceMode.dynamicScreenQr,
                    child: Text(strings.attendanceDynamicQr),
                  ),
                  DropdownMenuItem(
                    value: AttendanceMode.adminOnly,
                    child: Text(strings.attendanceAdminOnly),
                  ),
                ],
                onChanged: busy
                    ? null
                    : (value) {
                        if (value != null) setState(() => _mode = value);
                      },
              ),
              const SizedBox(height: 8),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                value: _rejectMock,
                onChanged: busy
                    ? null
                    : (value) => setState(() => _rejectMock = value),
                secondary: const _IconBadge(
                  icon: Icons.location_searching_rounded,
                ),
                title: Text(strings.attendanceRejectMock),
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                value: _autoRegister,
                onChanged: busy
                    ? null
                    : (value) => setState(() => _autoRegister = value),
                secondary: const _IconBadge(icon: Icons.how_to_reg_outlined),
                title: Text(strings.attendanceAutoRegister),
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                value: _autoApproveAdmins,
                onChanged: busy
                    ? null
                    : (value) => setState(() => _autoApproveAdmins = value),
                secondary: const _IconBadge(icon: Icons.verified_user_outlined),
                title: Text(strings.attendanceAutoApproveAdmin),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        AttendanceCenterGeofenceSummary(
          centers: widget.centers,
          errorMessage: widget.centersErrorMessage,
          onRetry: context.read<WorkspaceManagementCubit>().loadCenters,
          onManageCenters: widget.onManageCenters,
        ),
        if (widget.errorMessage != null) ...[
          const SizedBox(height: 12),
          _InlineError(message: widget.errorMessage!),
        ],
        const SizedBox(height: 14),
        AppButton(
          label: strings.attendanceSave,
          icon: Icons.save_outlined,
          isExpanded: true,
          isLoading: widget.busyAction == 'attendanceSettings',
          onPressed: busy ? null : _save,
        ),
        if (_mode == AttendanceMode.staticGlobalQr &&
            widget.settings.staticCode != null) ...[
          const SizedBox(height: 14),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  strings.attendanceStaticCode,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                SelectableText(
                  _showCode ? widget.settings.staticCode! : '••••••••••••',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    letterSpacing: 2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (_showCode) ...[
                  const SizedBox(height: 10),
                  AppQrCode(
                    data: AttendanceQrPayload(
                      teacherId: widget.settings.teacherId,
                      code: widget.settings.staticCode!,
                    ).toQrValue(),
                    label: strings.attendanceStaticCode,
                    description: strings.qrScanInstruction,
                    fileName: 'attendance-static-code',
                    size: 184,
                  ),
                ],
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => setState(() => _showCode = !_showCode),
                  icon: Icon(
                    _showCode ? Icons.visibility_off : Icons.visibility,
                  ),
                  label: Text(
                    _showCode
                        ? strings.attendanceHideCode
                        : strings.attendanceRevealCode,
                  ),
                ),
                const SizedBox(height: 8),
                AppButton(
                  label: strings.attendanceRegenerateCode,
                  icon: Icons.autorenew_rounded,
                  variant: AppButtonVariant.secondary,
                  isExpanded: true,
                  isLoading: widget.busyAction == 'regenerateCode',
                  onPressed: busy ? null : _regenerate,
                ),
              ],
            ),
          ),
        ],
        if (_mode == AttendanceMode.dynamicScreenQr) ...[
          const SizedBox(height: 14),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  strings.attendanceDisplayQrTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  strings.attendanceDynamicQr,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed:
                      widget.settings.mode == AttendanceMode.dynamicScreenQr
                      ? _showDynamicQr
                      : null,
                  icon: const Icon(Icons.qr_code_2_rounded),
                  label: Text(strings.attendanceShowDisplayQr),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _save() async {
    final strings = AppLocalizations.of(context)!;
    await context.read<WorkspaceManagementCubit>().saveAttendanceSettings(
      TeacherAttendanceSettings(
        teacherId: widget.settings.teacherId,
        mode: _mode,
        rejectMockLocations: _rejectMock,
        autoRegisterOnScan: _autoRegister,
        staticCode: widget.settings.staticCode,
        autoApproveGroupAdminScans: _autoApproveAdmins,
      ),
    );
    if (mounted &&
        context.read<WorkspaceManagementCubit>().state.errorMessage == null) {
      showAppSnackBar(
        context,
        message: strings.attendanceSaved,
        type: AppSnackBarType.success,
      );
    }
  }

  Future<void> _regenerate() async {
    final strings = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.attendanceRegenerateCode),
        content: Text(strings.attendanceRegenerateConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.teamCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.attendanceRegenerateCode),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await context.read<WorkspaceManagementCubit>().regenerateStaticCode();
    if (mounted &&
        context.read<WorkspaceManagementCubit>().state.errorMessage == null) {
      setState(() => _showCode = false);
      showAppSnackBar(
        context,
        message: strings.attendanceCodeRegenerated,
        type: AppSnackBarType.success,
      );
    }
  }

  Future<void> _showDynamicQr() async {
    await showDialog<void>(
      context: context,
      builder: (_) => const _AttendanceDisplayQrDialog(),
    );
  }
}

class _AttendanceDisplayQrDialog extends StatefulWidget {
  const _AttendanceDisplayQrDialog();

  @override
  State<_AttendanceDisplayQrDialog> createState() =>
      _AttendanceDisplayQrDialogState();
}

class _AttendanceDisplayQrDialogState
    extends State<_AttendanceDisplayQrDialog> {
  Timer? _timer;
  AttendanceQrPayload? _payload;
  String? _error;
  int _secondsRemaining = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadCode();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadCode() async {
    if (_loading && _payload != null) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final response = await getIt<ApiService>().get(
        ApiConstants.attendanceDisplayCode,
      );
      if (!mounted) return;
      if (response is! Map<Object?, Object?> ||
          response['teacherId'] is! String ||
          response['code'] is! String ||
          response['expiresInSeconds'] is! num) {
        throw const FormatException('Invalid attendance display code');
      }
      final payload = AttendanceQrPayload(
        teacherId: response['teacherId']! as String,
        code: response['code']! as String,
      );
      final expiry = (response['expiresInSeconds']! as num).toInt();
      _timer?.cancel();
      setState(() {
        _payload = payload;
        _secondsRemaining = expiry.clamp(1, 60).toInt();
        _loading = false;
      });
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }
        if (_secondsRemaining <= 1) {
          timer.cancel();
          _loadCode();
          return;
        }
        setState(() => _secondsRemaining--);
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _payload = null;
        _loading = false;
        _error = AppLocalizations.of(context)!.attendanceDisplayQrUnavailable;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.attendanceDisplayQrTitle),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_loading && _payload == null)
                const Padding(
                  padding: EdgeInsets.all(36),
                  child: CircularProgressIndicator(),
                )
              else if (_error != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  child: Text(_error!, textAlign: TextAlign.center),
                )
              else if (_payload != null) ...[
                AppQrCode(
                  data: _payload!.toQrValue(),
                  label: strings.attendanceDisplayQrTitle,
                  description: strings.qrScanInstruction,
                  fileName: 'attendance-dynamic-code',
                  size: 220,
                ),
                const SizedBox(height: 8),
                Text(
                  strings.attendanceDisplayQrExpires(_secondsRemaining),
                  textAlign: TextAlign.center,
                ),
              ],
              if (_loading && _payload != null)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: LinearProgressIndicator(),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _loading ? null : _loadCode,
          child: Text(strings.attendanceDisplayQrRefresh),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.teamCancel),
        ),
      ],
    );
  }
}

class WorkspaceCentersScreen extends StatelessWidget {
  const WorkspaceCentersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        title: Text(strings.centersTitle),
        leading: const BackButton(),
        actions: [
          IconButton(
            tooltip: strings.workspaceRetry,
            onPressed: context.read<WorkspaceManagementCubit>().loadCenters,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: BlocBuilder<WorkspaceManagementCubit, WorkspaceManagementState>(
        builder: (context, state) {
          final cubit = context.read<WorkspaceManagementCubit>();
          if (state.centers.isEmpty &&
              state.status == WorkspaceManagementStatus.loading) {
            return const AppLoadingState();
          }
          if (state.centers.isEmpty &&
              state.status == WorkspaceManagementStatus.failure) {
            return AppErrorState(
              title: strings.centersTitle,
              message: state.errorMessage ?? '',
              retryLabel: strings.workspaceRetry,
              onRetry: cubit.loadCenters,
            );
          }
          return RefreshIndicator(
            onRefresh: cubit.loadCenters,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
              children: [
                _IntroCard(
                  icon: Icons.school_rounded,
                  title: strings.centersTitle,
                  description: strings.moreCentersSubtitle,
                ),
                const SizedBox(height: 14),
                if (state.errorMessage != null) ...[
                  _InlineError(message: state.errorMessage!),
                  const SizedBox(height: 12),
                ],
                if (state.centers.isEmpty)
                  AppCard(
                    child: AppEmptyState(
                      title: strings.centersEmpty,
                      icon: Icons.apartment_outlined,
                    ),
                  )
                else
                  for (final center in state.centers) ...[
                    AppCard(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _IconBadge(
                            icon: Icons.apartment_rounded,
                            size: 42,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  center.name,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                if (center.address != null) ...[
                                  const SizedBox(height: 3),
                                  Text(
                                    center.address!,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                ],
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 6,
                                  children: [
                                    _StatusPill(
                                      icon: center.isOwner
                                          ? Icons.verified_outlined
                                          : Icons.school_outlined,
                                      label: center.isOwner
                                          ? strings.centerOwner
                                          : strings.centerTeacher,
                                      color: center.isOwner
                                          ? AppColors.success
                                          : Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                    ),
                                    _StatusPill(
                                      icon: Icons.radar_rounded,
                                      label:
                                          '${strings.centerGeofenceRadius}: ${center.geofenceRadiusMeters} m',
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.secondary,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _IntroCard extends StatelessWidget {
  const _IntroCard({
    required this.icon,
    required this.title,
    required this.description,
  });
  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) => AppCard(
    color: Theme.of(context).colorScheme.primaryContainer,
    child: Row(
      children: [
        _IconBadge(icon: icon, size: 44),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 3),
              Text(description, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    ),
  );
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon, this.size = 40});
  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: color, size: 21),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.icon,
    required this.label,
    required this.color,
  });
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsetsDirectional.fromSTEB(9, 5, 9, 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .10),
      borderRadius: BorderRadius.circular(99),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 5),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
        ),
      ],
    ),
  );
}

class _InlineError extends StatelessWidget {
  const _InlineError({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.errorContainer,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error),
        const SizedBox(width: 8),
        Expanded(child: Text(message)),
      ],
    ),
  );
}
