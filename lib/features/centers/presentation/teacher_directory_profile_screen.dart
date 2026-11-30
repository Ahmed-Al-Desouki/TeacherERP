import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/center_models.dart';
import 'centers_cubit.dart';
import 'teacher_directory_widgets.dart';
import 'widgets/center_common_widgets.dart';

class TeacherDirectoryProfileScreen extends StatefulWidget {
  const TeacherDirectoryProfileScreen({required this.teacherId, super.key});

  final String teacherId;

  @override
  State<TeacherDirectoryProfileScreen> createState() =>
      _TeacherDirectoryProfileScreenState();
}

class _TeacherDirectoryProfileScreenState
    extends State<TeacherDirectoryProfileScreen> {
  final _gradeController = TextEditingController();
  Timer? _filterDebounce;

  @override
  void dispose() {
    _filterDebounce?.cancel();
    _gradeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.teacherDirectoryProfile),
      ),
      body: BlocBuilder<CentersCubit, CentersState>(
        builder: (context, state) {
          final profile = state.teacherProfile;
          if (profile == null &&
              state.teacherProfileStatus == CenterContentStatus.loading) {
            return const CenterLoadingList(count: 2);
          }
          if (profile == null &&
              state.teacherProfileStatus == CenterContentStatus.failure) {
            return AppErrorState(
              title: strings.teacherDirectoryProfile,
              message: state.teacherProfileError ?? strings.workspaceRetry,
              retryLabel: strings.workspaceRetry,
              onRetry: () => _loadProfile(),
            );
          }
          if (profile == null) return const SizedBox.shrink();
          return ListView(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
            children: [
              TeacherDirectoryHeader(profile: profile),
              const SizedBox(height: 16),
              TeacherDirectoryCenters(centers: profile.centers),
              const SizedBox(height: 18),
              Text(
                strings.teacherGroups,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _gradeController,
                maxLength: 50,
                textInputAction: TextInputAction.search,
                onChanged: _onGradeChanged,
                decoration: InputDecoration(
                  labelText: strings.teacherGradeFilter,
                  hintText: strings.teacherGradeFilterHint,
                  prefixIcon: const Icon(Icons.filter_alt_outlined),
                  counterText: '',
                  suffixIcon: IconButton(
                    tooltip: strings.teacherGradeFilterClear,
                    onPressed: () {
                      _filterDebounce?.cancel();
                      _gradeController.clear();
                      _loadProfile();
                    },
                    icon: const Icon(Icons.close_rounded),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (state.teacherProfileStatus == CenterContentStatus.loading)
                const LinearProgressIndicator(),
              if (state.teacherProfileStatus == CenterContentStatus.failure)
                AppCard(
                  child: Column(
                    children: [
                      Text(state.teacherProfileError ?? strings.workspaceRetry),
                      TextButton.icon(
                        onPressed: () => _loadProfile(),
                        icon: const Icon(Icons.refresh_rounded),
                        label: Text(strings.workspaceRetry),
                      ),
                    ],
                  ),
                ),
              if (state.teacherProfileStatus == CenterContentStatus.success &&
                  profile.groups.items.isEmpty)
                AppEmptyState(
                  title: strings.teacherGroupsEmpty,
                  icon: Icons.school_outlined,
                ),
              for (final group in profile.groups.items) ...[
                DirectoryGroupCard(
                  group: group,
                  centerName: _centerName(profile.centers, group.centerId),
                ),
                const SizedBox(height: 10),
              ],
              if (state.teacherProfileHasMore)
                Center(
                  child: TextButton.icon(
                    onPressed:
                        state.teacherProfileStatus ==
                            CenterContentStatus.loading
                        ? null
                        : () => _loadProfile(append: true),
                    icon: const Icon(Icons.expand_more_rounded),
                    label: Text(strings.centerLoadMore),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  void _onGradeChanged(String value) {
    _filterDebounce?.cancel();
    _filterDebounce = Timer(const Duration(milliseconds: 400), _loadProfile);
  }

  void _loadProfile({bool append = false}) {
    if (!mounted) return;
    context.read<CentersCubit>().loadTeacherProfile(
      widget.teacherId,
      gradeLevel: _gradeController.text,
      append: append,
    );
  }

  String? _centerName(List<DirectoryCenterInfo> centers, String centerId) {
    for (final center in centers) {
      if (center.id == centerId) return center.name;
    }
    return null;
  }
}
