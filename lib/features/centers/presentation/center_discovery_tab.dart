import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/center_models.dart';
import 'centers_cubit.dart';
import 'widgets/center_common_widgets.dart';

class CenterDiscoveryTab extends StatefulWidget {
  const CenterDiscoveryTab({super.key});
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
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                onPressed: () {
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
              if (state.directoryTerm.length < 2)
                return Center(
                  child: Text(
                    strings.centerSearchNeedTwoChars,
                    textAlign: TextAlign.center,
                  ),
                );
              if (state.directoryStatus == CenterContentStatus.loading &&
                  state.directoryResults.isEmpty)
                return const CenterLoadingList(count: 2);
              if (state.directoryStatus == CenterContentStatus.failure)
                return Center(
                  child: TextButton.icon(
                    onPressed: () => context.read<CentersCubit>().searchCenters(
                      state.directoryTerm,
                    ),
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(state.directoryError ?? strings.workspaceRetry),
                  ),
                );
              if (state.directoryResults.isEmpty)
                return Center(child: Text(strings.centerSearchEmpty));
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
                    if (index == state.directoryResults.length)
                      return Center(
                        child: TextButton(
                          onPressed: () => context
                              .read<CentersCubit>()
                              .searchCenters(state.directoryTerm, append: true),
                          child: Text(strings.centerLoadMore),
                        ),
                      );
                    return _DirectoryCenterCard(
                      center: state.directoryResults[index],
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
  const _DirectoryCenterCard({required this.center});
  final CenterDirectoryItem center;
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
              const CenterIconBadge(
                icon: Icons.apartment_rounded,
                color: Color(0xff1E40AF),
                size: 40,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  center.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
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
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                center.teachers
                    .map(
                      (teacher) => teacher.subject == null
                          ? teacher.name
                          : '${teacher.name} · ${teacher.subject}',
                    )
                    .join('، '),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }
}
