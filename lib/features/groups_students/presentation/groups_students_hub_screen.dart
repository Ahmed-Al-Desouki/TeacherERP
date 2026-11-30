import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/utils/session_manager.dart';
import '../../../l10n/app_localizations.dart';
import 'group_list_tab.dart';
import 'groups_students_cubit.dart';
import 'students_list_tab.dart';

class GroupsStudentsHubScreen extends StatefulWidget {
  const GroupsStudentsHubScreen({super.key});

  @override
  State<GroupsStudentsHubScreen> createState() =>
      _GroupsStudentsHubScreenState();
}

class _GroupsStudentsHubScreenState extends State<GroupsStudentsHubScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<GroupsStudentsCubit>().loadInitial();
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  strings.groupsStudentsTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  strings.groupsStudentsSubtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                TabBar(
                  tabs: [
                    Tab(text: strings.groupsTab),
                    Tab(text: strings.studentsTab),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                GroupListTab(canEdit: getIt<SessionManager>().isTenantOwner),
                const StudentsListTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
