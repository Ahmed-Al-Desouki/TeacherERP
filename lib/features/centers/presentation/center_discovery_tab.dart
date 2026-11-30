import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/center_models.dart';
import 'centers_cubit.dart';
import 'widgets/center_common_widgets.dart';

class CenterDiscoveryTab extends StatefulWidget {
  const CenterDiscoveryTab({super.key, this.canRequestJoin = true});
  final bool canRequestJoin;
  @override
  State<CenterDiscoveryTab> createState() => _CenterDiscoveryTabState();
}

class _CenterDiscoveryTabState extends State<CenterDiscoveryTab> {
  final _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 8),
          child: TextField(
            controller: _controller,
            maxLength: 50,
            onChanged: (value) {
              _debounce?.cancel();
              _debounce = Timer(
                const Duration(milliseconds: 400),
                () => context.read<CentersCubit>().searchCenters(value),
              );
            },
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: strings.centerSearchHint,
              counterText: '',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                onPressed: () {
                  _debounce?.cancel();
                  _controller.clear();
                  context.read<CentersCubit>().searchCenters('');
                },
                icon: const Icon(Icons.close_rounded),
              ),
            ),
          ),
        ),
        Expanded(
          child: BlocBuilder<CentersCubit, CentersState>(
            builder: (context, state) {
              if (state.directoryTerm.length < 2) {
                return Center(
                  child: Text(
                    strings.centerSearchNeedTwoChars,
                    textAlign: TextAlign.center,
                  ),
                );
              }
              if (state.directoryStatus == CenterContentStatus.loading &&
                  state.directoryResults.isEmpty) {
                return const CenterLoadingList(count: 2);
              }
              if (state.directoryStatus == CenterContentStatus.failure) {
                return Center(
                  child: TextButton.icon(
                    onPressed: () => context.read<CentersCubit>().searchCenters(
                      state.directoryTerm,
                    ),
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(state.directoryError ?? strings.workspaceRetry),
                  ),
                );
              }
              if (state.directoryResults.isEmpty) {
                return Center(child: Text(strings.centerSearchEmpty));
              }
              return RefreshIndicator(
                onRefresh: () => context.read<CentersCubit>().searchCenters(
                  state.directoryTerm,
                ),
                child: ListView.separated(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 20),
                  itemCount:
                      state.directoryResults.length +
                      (state.directoryHasMore ? 1 : 0),
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    if (index == state.directoryResults.length) {
                      return Center(
                        child: TextButton(
                          onPressed: () => context
                              .read<CentersCubit>()
                              .searchCenters(state.directoryTerm, append: true),
                          child: Text(strings.centerLoadMore),
                        ),
                      );
                    }
                    return _DirectoryCenterCard(
                      center: state.directoryResults[index],
                      canRequestJoin: widget.canRequestJoin,
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _DirectoryCenterCard extends StatelessWidget {
  const _DirectoryCenterCard({
    required this.center,
    required this.canRequestJoin,
  });
  final CenterDirectoryItem center;
  final bool canRequestJoin;
  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final cubit = context.read<CentersCubit>();
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CenterIconBadge(icon: Icons.apartment_rounded, size: 40),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  center.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              if (canRequestJoin)
                FilledButton.tonal(
                  onPressed: cubit.state.busyAction == null
                      ? () async {
                          await cubit.requestToJoin(center.centerId);
                          if (!context.mounted) return;
                          final error = cubit.state.errorMessage;
                          showAppSnackBar(
                            context,
                            message: error ?? strings.centerJoinSuccess,
                            type: error == null
                                ? AppSnackBarType.success
                                : AppSnackBarType.error,
                          );
                        }
                      : null,
                  child: Text(strings.centerJoin),
                ),
            ],
          ),
          if (center.address?.isNotEmpty == true)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(center.address!),
            ),
          if (center.teachers.isNotEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final teacher in center.teachers)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(bottom: 8),
                      child: AppCard(
                        onTap: () => context.push(
                          AppRouter.kTeacherDirectoryProfile.replaceFirst(
                            ':id',
                            teacher.teacherId,
                          ),
                        ),
                        padding: const EdgeInsetsDirectional.all(10),
                        child: Row(
                          children: [
                            AppAvatar(
                              semanticLabel: teacher.name,
                              imageUrl: teacher.imageUrl,
                              displayName: teacher.name,
                              size: 36,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    teacher.name,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleSmall,
                                  ),
                                  if (teacher.subject?.isNotEmpty == true)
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
                            const SizedBox(width: 6),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
