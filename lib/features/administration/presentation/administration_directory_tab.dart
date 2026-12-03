import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../../workspace/presentation/workspace_cubit.dart';
import '../domain/administration_models.dart';
import 'admin_directory_card.dart';
import 'admin_create_center_sheet.dart';
import 'admin_create_teacher_sheet.dart';
import 'admin_teacher_picker_sheet.dart';
import 'administration_cubit.dart';

class AdministrationDirectoryTab extends StatefulWidget {
  const AdministrationDirectoryTab({super.key, required this.mode});

  final AdministrationDirectoryMode mode;

  @override
  State<AdministrationDirectoryTab> createState() =>
      _AdministrationDirectoryTabState();
}

class _AdministrationDirectoryTabState
    extends State<AdministrationDirectoryTab> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _load();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isTeachers = widget.mode == AdministrationDirectoryMode.teachers;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 18, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  isTeachers ? l10n.teachers : l10n.centers,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              FilledButton.icon(
                onPressed: isTeachers ? _createTeacher : _createCenter,
                icon: Icon(
                  isTeachers ? Icons.person_add_alt_1 : Icons.add_business,
                ),
                label: Text(
                  isTeachers ? l10n.adminCreateTeacher : l10n.adminCreateCenter,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.adminDirectoryVisibilityNote,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: _searchController,
                  label: l10n.adminSearchDirectory,
                  prefixIcon: Icons.search_rounded,
                  textInputAction: TextInputAction.search,
                  onFieldSubmitted: (_) => _search(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: l10n.adminSearchDirectory,
                onPressed: _search,
                icon: const Icon(Icons.search_rounded),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: BlocBuilder<AdministrationCubit, AdministrationState>(
              builder: (context, state) {
                if (state.isSearchingDirectory) {
                  return const SizedBox(
                    height: 160,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (state.directoryError != null) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.directoryError!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: _load,
                          icon: const Icon(Icons.refresh_rounded),
                          label: Text(
                            AppLocalizations.of(context)!.workspaceRetry,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                final empty = isTeachers
                    ? state.teachers.isEmpty
                    : state.centers.isEmpty;
                if (empty) {
                  return SizedBox(
                    height: 160,
                    child: Center(
                      child: Text(
                        l10n.adminNoDirectoryResults,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  );
                }
                final itemCount = isTeachers
                    ? state.teachers.length
                    : state.centers.length;
                return ListView.separated(
                  itemCount: itemCount + (state.directoryHasMore ? 1 : 0),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    if (index == itemCount) {
                      return Center(
                        child: TextButton.icon(
                          onPressed: context
                              .read<AdministrationCubit>()
                              .loadMoreDirectory,
                          icon: const Icon(Icons.expand_more_rounded),
                          label: Text(l10n.centerLoadMore),
                        ),
                      );
                    }
                    if (isTeachers) {
                      final teacher = state.teachers[index];
                      return AppCard(
                        child: Column(
                          children: [
                            ListTile(
                              leading: const Icon(Icons.school_outlined),
                              title: Text(teacher.fullName),
                              subtitle: Text(
                                teacher.email,
                                textDirection: TextDirection.ltr,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                start: 72,
                                end: 12,
                              ),
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  StatusBadge(
                                    label: teacher.isActivated
                                        ? l10n.adminAccountActivated
                                        : l10n.adminAccountNeedsActivation,
                                    tone: teacher.isActivated
                                        ? StatusBadgeTone.success
                                        : StatusBadgeTone.warning,
                                  ),
                                  StatusBadge(
                                    label: teacher.tenantStatus == 'Active'
                                        ? l10n.adminTenantActive
                                        : l10n.adminTenantSuspended,
                                    tone: teacher.tenantStatus == 'Active'
                                        ? StatusBadgeTone.success
                                        : StatusBadgeTone.neutral,
                                  ),
                                ],
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: TextButton.icon(
                                onPressed: () =>
                                    _createCenterForTeacher(teacher),
                                icon: const Icon(Icons.add_business_outlined),
                                label: Text(l10n.adminCreateCenter),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    final center = state.centers[index];
                    return AdminDirectoryCard(
                      center: center,
                      onLinkTeacher: () => _linkTeacher(center),
                      onOpen: () => _showCenterTeachers(center),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _search() {
    _load();
  }

  void _load() {
    final cubit = context.read<AdministrationCubit>();
    if (widget.mode == AdministrationDirectoryMode.teachers) {
      cubit.loadTeachers(_searchController.text);
    } else {
      cubit.loadCenters(_searchController.text);
    }
  }

  Future<void> _createTeacher() async {
    final teacher = await showAdminCreateTeacherSheet(context);
    if (!mounted || teacher == null) return;
    _refreshDashboard();
    final l10n = AppLocalizations.of(context)!;
    showAppSnackBar(
      context,
      message: l10n.adminTeacherCreated,
      type: AppSnackBarType.success,
    );
    _load();
    final createCenter = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.school_outlined),
        title: Text(l10n.adminCreateCenter),
        content: Text(l10n.adminCreateCenterForTeacher),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.teamCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.adminCreateCenter),
          ),
        ],
      ),
    );
    if (!mounted || createCenter != true) return;
    _createCenterForTeacher(teacher);
  }

  Future<void> _createCenterForTeacher(AdminTeacher teacher) async {
    final l10n = AppLocalizations.of(context)!;
    final center = await showAdminCreateCenterSheet(
      context,
      initialOwnerId: teacher.userId,
      initialOwnerName: teacher.fullName,
    );
    if (!mounted || center == null) return;
    _refreshDashboard();
    _load();
    showAppSnackBar(
      context,
      message: l10n.adminCenterCreated,
      type: AppSnackBarType.success,
    );
  }

  Future<void> _createCenter() async {
    final center = await showAdminCreateCenterSheet(context);
    if (!mounted || center == null) return;
    _refreshDashboard();
    showAppSnackBar(
      context,
      message: AppLocalizations.of(context)!.adminCenterCreated,
      type: AppSnackBarType.success,
    );
    _load();
  }

  Future<void> _linkTeacher(AdminCenter center) async {
    final teacher = await showAdminTeacherPicker(context);
    if (!mounted || teacher == null) return;
    final l10n = AppLocalizations.of(context)!;
    await context.read<AdministrationCubit>().loadCenterTeachers(center.id);
    if (!mounted) return;
    final existing = context.read<AdministrationCubit>().state.centerTeachers;
    if (existing.any(
      (item) => item.userId == teacher.teacherId && item.status == 'Active',
    )) {
      showAppSnackBar(
        context,
        message: l10n.adminTeacherAlreadyLinked,
        type: AppSnackBarType.info,
      );
      return;
    }
    final saved = await context.read<AdministrationCubit>().linkTeacherToCenter(
      centerId: center.id,
      teacherUserId: teacher.teacherId,
    );
    if (!mounted) return;
    if (saved) {
      _refreshDashboard();
      showAppSnackBar(
        context,
        message: l10n.adminTeacherLinked,
        type: AppSnackBarType.success,
      );
      _load();
    } else {
      final message = context.read<AdministrationCubit>().state.errorMessage;
      if (message != null) {
        showAppSnackBar(context, message: message, type: AppSnackBarType.error);
      }
    }
  }

  Future<void> _showCenterTeachers(AdminCenter center) async {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<AdministrationCubit>();
    await cubit.loadCenterTeachers(center.id);
    if (!mounted) return;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => BlocProvider.value(
        value: cubit,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 24),
            child: SizedBox(
              height: MediaQuery.sizeOf(sheetContext).height * .55,
              child: BlocBuilder<AdministrationCubit, AdministrationState>(
                builder: (context, state) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      center.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    if (state.isSearchingDirectory)
                      const Expanded(
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (state.directoryError != null)
                      Expanded(
                        child: Center(child: Text(state.directoryError!)),
                      )
                    else if (state.centerTeachers.isEmpty)
                      Expanded(
                        child: Center(
                          child: Text(l10n.adminNoDirectoryResults),
                        ),
                      )
                    else
                      Expanded(
                        child: ListView(
                          children: [
                            for (final teacher in state.centerTeachers)
                              ListTile(
                                leading: const Icon(Icons.school_outlined),
                                title: Text(teacher.fullName),
                                subtitle: Text(
                                  teacher.email,
                                  textDirection: TextDirection.ltr,
                                ),
                                trailing: StatusBadge(
                                  label: teacher.status,
                                  tone: teacher.status == 'Active'
                                      ? StatusBadgeTone.success
                                      : StatusBadgeTone.neutral,
                                ),
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _refreshDashboard() {
    context.read<WorkspaceCubit>().load(
      administrator: true,
      teacherDashboardEnabled: false,
      tenantWorkspaceEnabled: false,
    );
  }
}
