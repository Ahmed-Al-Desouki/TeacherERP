import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/workspace_models.dart';
import 'workspace_management_cubit.dart';

class WorkspaceTeacherProfileScreen extends StatelessWidget {
  const WorkspaceTeacherProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        title: Text(strings.teacherProfileTitle),
        leading: const BackButton(),
      ),
      body: BlocBuilder<WorkspaceManagementCubit, WorkspaceManagementState>(
        builder: (context, state) {
          final cubit = context.read<WorkspaceManagementCubit>();
          final profile = state.teacherProfile;
          if (profile == null &&
              state.status == WorkspaceManagementStatus.failure) {
            return AppErrorState(
              title: strings.teacherProfileTitle,
              message: state.errorMessage ?? '',
              retryLabel: strings.workspaceRetry,
              onRetry: cubit.loadTeacherProfile,
            );
          }
          if (profile == null) return const AppLoadingState();
          return _TeacherProfileForm(
            key: ValueKey('${profile.name}|${profile.subject}'),
            profile: profile,
            saving: state.busyAction == 'teacherProfile',
            errorMessage: state.errorMessage,
          );
        },
      ),
    );
  }
}

class _TeacherProfileForm extends StatefulWidget {
  const _TeacherProfileForm({
    super.key,
    required this.profile,
    required this.saving,
    required this.errorMessage,
  });

  final TeacherWorkspaceProfile profile;
  final bool saving;
  final String? errorMessage;

  @override
  State<_TeacherProfileForm> createState() => _TeacherProfileFormState();
}

class _TeacherProfileFormState extends State<_TeacherProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.profile.name);
  late final _subject = TextEditingController(
    text: widget.profile.subject ?? '',
  );

  @override
  void dispose() {
    _name.dispose();
    _subject.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
      children: [
        AppCard(
          child: Row(
            children: [
              Icon(
                Icons.school_rounded,
                color: Theme.of(context).colorScheme.primary,
                size: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  strings.teacherProfileDescription,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        AppCard(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                AppTextField(
                  controller: _name,
                  label: strings.teacherProfileName,
                  prefixIcon: Icons.person_outline_rounded,
                  maxLength: 150,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    final name = value?.trim() ?? '';
                    if (name.isEmpty) return strings.teacherProfileNameRequired;
                    if (name.length > 150) {
                      return strings.teacherProfileNameLimit;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _subject,
                  label: strings.teacherProfileSubject,
                  prefixIcon: Icons.auto_stories_outlined,
                  maxLength: 100,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _save(),
                  validator: (value) {
                    final subject = value?.trim() ?? '';
                    if (subject.isEmpty) {
                      return strings.teacherProfileSubjectRequired;
                    }
                    if (subject.length > 100) {
                      return strings.teacherProfileSubjectLimit;
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        if (widget.errorMessage != null) ...[
          const SizedBox(height: 12),
          AppCard(
            child: Text(
              widget.errorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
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
    if (_formKey.currentState?.validate() != true) return;
    final cubit = context.read<WorkspaceManagementCubit>();
    await cubit.saveTeacherProfile(
      TeacherWorkspaceProfile(
        name: _name.text.trim(),
        subject: _subject.text.trim(),
      ),
    );
    if (!mounted || cubit.state.errorMessage != null) return;
    showAppSnackBar(
      context,
      message: AppLocalizations.of(context)!.teacherProfileSaved,
      type: AppSnackBarType.success,
    );
  }
}
