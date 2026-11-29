import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import '../../centers/domain/center_models.dart';
import 'administration_cubit.dart';

Future<CenterDirectoryTeacher?> showAdminTeacherPicker(BuildContext context) =>
    showModalBottomSheet<CenterDirectoryTeacher>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => BlocProvider.value(
        value: context.read<AdministrationCubit>(),
        child: const _AdminTeacherPickerSheet(),
      ),
    );

class _AdminTeacherPickerSheet extends StatefulWidget {
  const _AdminTeacherPickerSheet();

  @override
  State<_AdminTeacherPickerSheet> createState() =>
      _AdminTeacherPickerSheetState();
}

class _AdminTeacherPickerSheetState extends State<_AdminTeacherPickerSheet> {
  final _controller = TextEditingController();
  bool _searched = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<AdministrationCubit>();
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          20,
          8,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * .72,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.adminChooseTeacher,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      controller: _controller,
                      label: l10n.adminTeacherPickerSearch,
                      prefixIcon: Icons.search_rounded,
                      textInputAction: TextInputAction.search,
                      onFieldSubmitted: (_) => _search(cubit),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: l10n.adminSearchDirectory,
                    onPressed: () => _search(cubit),
                    icon: const Icon(Icons.search_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: BlocBuilder<AdministrationCubit, AdministrationState>(
                  builder: (context, state) {
                    if (!_searched) {
                      return Center(
                        child: Text(
                          l10n.adminDirectoryHint,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      );
                    }
                    if (state.isSearchingDirectory) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state.directoryError != null) {
                      return Center(
                        child: Text(
                          state.directoryError!,
                          textAlign: TextAlign.center,
                        ),
                      );
                    }
                    final availableTeachers = state.teachers
                        .where(
                          (teacher) =>
                              teacher.tenantStatus == null ||
                              teacher.tenantStatus == 'Active',
                        )
                        .toList(growable: false);
                    if (availableTeachers.isEmpty) {
                      return Center(child: Text(l10n.adminNoDirectoryResults));
                    }
                    return ListView.separated(
                      itemCount:
                          availableTeachers.length +
                          (state.directoryHasMore ? 1 : 0),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        if (index == availableTeachers.length) {
                          return TextButton.icon(
                            onPressed: cubit.loadMoreDirectory,
                            icon: const Icon(Icons.expand_more_rounded),
                            label: Text(l10n.centerLoadMore),
                          );
                        }
                        final teacher = availableTeachers[index];
                        return AppCard(
                          onTap: () => Navigator.of(context).pop(
                            CenterDirectoryTeacher(
                              teacherId: teacher.userId,
                              name: teacher.fullName,
                              subject: teacher.subject,
                            ),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: Theme.of(
                                  context,
                                ).colorScheme.primaryContainer,
                                child: Icon(
                                  Icons.school_outlined,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      teacher.fullName,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleSmall,
                                    ),
                                    if (teacher.subject != null)
                                      Text(
                                        teacher.subject!,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.onSurfaceVariant,
                                            ),
                                      ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right_rounded),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _search(AdministrationCubit cubit) {
    if (_controller.text.trim().length < 2) return;
    setState(() => _searched = true);
    cubit.loadTeachers(_controller.text);
  }
}
