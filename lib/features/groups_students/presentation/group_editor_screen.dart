import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import 'group_editor_form.dart';
import 'groups_students_cubit.dart';

class GroupEditorScreen extends StatelessWidget {
  const GroupEditorScreen({super.key, this.groupId, this.scheduleOnly = false});

  final String? groupId;
  final bool scheduleOnly;

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
    builder: (context, state) {
      final strings = AppLocalizations.of(context)!;
      if (groupId != null &&
          state.groupStatus == FeatureLoadStatus.loading &&
          state.group == null) {
        return AppScaffold(
          appBar: AppBar(
            leading: const BackButton(),
            title: Text(strings.groupEdit),
          ),
          body: const AppLoadingState(),
        );
      }
      if (groupId != null && state.groupStatus == FeatureLoadStatus.failure) {
        return AppScaffold(
          appBar: AppBar(
            leading: const BackButton(),
            title: Text(strings.groupEdit),
          ),
          body: AppErrorState(
            message: state.errorMessage ?? strings.authGenericError,
            retryLabel: strings.workspaceRetry,
            onRetry: () =>
                context.read<GroupsStudentsCubit>().loadGroup(groupId!),
          ),
        );
      }
      return AppScaffold(
        appBar: AppBar(
          leading: const BackButton(),
          title: Text(
            scheduleOnly
                ? strings.groupSchedule
                : groupId == null
                ? strings.groupCreate
                : strings.groupEdit,
          ),
        ),
        body: GroupEditorForm(
          key: ValueKey('${groupId ?? 'new'}-${state.group?.id}-$scheduleOnly'),
          group: groupId == null ? null : state.group,
          scheduleOnly: scheduleOnly,
        ),
      );
    },
  );
}
