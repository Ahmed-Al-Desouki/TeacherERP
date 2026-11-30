import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_qr_code.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/groups_students_models.dart';
import 'group_code_value.dart';
import 'groups_students_cubit.dart';

class GroupJoinCodesScreen extends StatefulWidget {
  const GroupJoinCodesScreen({super.key, required this.groupId});
  final String groupId;

  @override
  State<GroupJoinCodesScreen> createState() => _GroupJoinCodesScreenState();
}

class _GroupJoinCodesScreenState extends State<GroupJoinCodesScreen> {
  bool? _staticEnabled;
  bool? _dynamicEnabled;
  bool _rotateStatic = false;
  bool _rotateDynamic = false;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return BlocListener<GroupsStudentsCubit, GroupsStudentsState>(
      listenWhen: (previous, current) =>
          previous.joinCodes != current.joinCodes,
      listener: (context, state) {
        final codes = state.joinCodes;
        if (codes == null || codes.groupId != widget.groupId) return;
        setState(() {
          _staticEnabled = codes.staticEnabled;
          _dynamicEnabled = codes.dynamicEnabled;
          _rotateStatic = false;
          _rotateDynamic = false;
        });
      },
      child: AppScaffold(
        appBar: AppBar(
          leading: const BackButton(),
          title: Text(strings.groupJoinCodes),
          actions: [
            IconButton(
              tooltip: strings.workspaceRetry,
              onPressed: () => context
                  .read<GroupsStudentsCubit>()
                  .loadJoinCodes(widget.groupId),
              icon: const Icon(Icons.refresh_rounded),
            ),
          ],
        ),
        body: BlocBuilder<GroupsStudentsCubit, GroupsStudentsState>(
          builder: (context, state) {
            final codes = state.joinCodes;
            if (state.joinCodesStatus == FeatureLoadStatus.loading &&
                codes == null) {
              return const AppLoadingState();
            }
            if (state.joinCodesStatus == FeatureLoadStatus.failure &&
                codes == null) {
              return AppErrorState(
                message: state.errorMessage ?? strings.authGenericError,
                retryLabel: strings.workspaceRetry,
                onRetry: () => context
                    .read<GroupsStudentsCubit>()
                    .loadJoinCodes(widget.groupId),
              );
            }
            if (codes == null) return const AppLoadingState();
            return ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 28),
              children: [
                AppCard(
                  child: Column(
                    children: [
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: Text(strings.groupJoinStaticEnabled),
                        subtitle: Text(strings.groupJoinStatic),
                        value: _staticEnabled ?? codes.staticEnabled,
                        onChanged: (value) =>
                            setState(() => _staticEnabled = value),
                      ),
                      if (codes.staticEnabled && codes.staticCode != null) ...[
                        const Divider(),
                        AppQrCode(
                          data: codes.staticJoinUrl ?? codes.staticCode!,
                          label: strings.groupJoinStatic,
                          description: strings.qrScanInstruction,
                          fileName: 'group-static-join-code',
                        ),
                        const SizedBox(height: 8),
                        GroupCodeValue(
                          label: strings.groupJoinStatic,
                          value: codes.staticCode!,
                          onCopy: () => _copy(context, codes.staticCode!),
                        ),
                        if (codes.staticJoinUrl != null)
                          GroupCodeValue(
                            label: strings.groupJoinUrl,
                            value: codes.staticJoinUrl!,
                            onCopy: () => _copy(context, codes.staticJoinUrl!),
                          ),
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: TextButton.icon(
                            onPressed: () =>
                                setState(() => _rotateStatic = !_rotateStatic),
                            icon: Icon(
                              _rotateStatic
                                  ? Icons.check_circle
                                  : Icons.autorenew_rounded,
                            ),
                            label: Text(strings.groupJoinRotateStatic),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                AppCard(
                  child: Column(
                    children: [
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: Text(strings.groupJoinDynamicEnabled),
                        subtitle: Text(strings.groupJoinDynamic),
                        value: _dynamicEnabled ?? codes.dynamicEnabled,
                        onChanged: (value) =>
                            setState(() => _dynamicEnabled = value),
                      ),
                      if (codes.dynamicEnabled &&
                          codes.dynamicCode != null) ...[
                        const Divider(),
                        AppQrCode(
                          data: codes.dynamicJoinUrl ?? codes.dynamicCode!,
                          label: strings.groupJoinDynamic,
                          description: strings.qrScanInstruction,
                          fileName: 'group-dynamic-join-code',
                        ),
                        const SizedBox(height: 8),
                        GroupCodeValue(
                          label: strings.groupJoinDynamic,
                          value: codes.dynamicCode!,
                          onCopy: () => _copy(context, codes.dynamicCode!),
                        ),
                        if (codes.dynamicJoinUrl != null)
                          GroupCodeValue(
                            label: strings.groupJoinUrl,
                            value: codes.dynamicJoinUrl!,
                            onCopy: () => _copy(context, codes.dynamicJoinUrl!),
                          ),
                        if (codes.dynamicExpiresInSeconds != null)
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              strings.groupJoinExpires(
                                codes.dynamicExpiresInSeconds!,
                              ),
                            ),
                          ),
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: TextButton.icon(
                            onPressed: () => setState(
                              () => _rotateDynamic = !_rotateDynamic,
                            ),
                            icon: Icon(
                              _rotateDynamic
                                  ? Icons.check_circle
                                  : Icons.autorenew_rounded,
                            ),
                            label: Text(strings.groupJoinRotateDynamic),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (state.errorMessage != null &&
                    state.actionStatus == FeatureActionStatus.failure) ...[
                  const SizedBox(height: 12),
                  AppCard(
                    child: Text(
                      state.errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                AppButton(
                  label: strings.groupJoinSave,
                  icon: Icons.save_outlined,
                  isExpanded: true,
                  isLoading: state.actionStatus == FeatureActionStatus.saving,
                  onPressed: state.actionStatus == FeatureActionStatus.saving
                      ? null
                      : () => _save(codes),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _save(GroupJoinCodes codes) async {
    final strings = AppLocalizations.of(context)!;
    final cubit = context.read<GroupsStudentsCubit>();
    final saved = await cubit.saveJoinCodes(
      widget.groupId,
      staticEnabled: _staticEnabled ?? codes.staticEnabled,
      dynamicEnabled: _dynamicEnabled ?? codes.dynamicEnabled,
      rotateStaticCode: _rotateStatic,
      rotateDynamicCode: _rotateDynamic,
    );
    if (!mounted || !saved) return;
    showAppSnackBar(
      context,
      message: strings.groupJoinSaved,
      type: AppSnackBarType.success,
    );
  }

  Future<void> _copy(BuildContext context, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    showAppSnackBar(
      context,
      message: AppLocalizations.of(context)!.groupJoinCopied,
      type: AppSnackBarType.success,
    );
  }
}
