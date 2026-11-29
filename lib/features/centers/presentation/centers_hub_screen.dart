import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/utils/session_manager.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';
import 'center_discovery_tab.dart';
import 'center_list_tab.dart';
import 'center_requests_tab.dart';
import 'widgets/center_common_widgets.dart';
import 'centers_cubit.dart';

class CentersHubScreen extends StatelessWidget {
  const CentersHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final canUseTeacherOnly =
        getIt<SessionManager>().canUseTeacherOnlyEndpoints;
    final tabLabels = [
      strings.centerMyCenters,
      if (canUseTeacherOnly) strings.centerRequests,
      if (canUseTeacherOnly) strings.centerDiscover,
    ];
    return DefaultTabController(
      length: tabLabels.length,
      child: Builder(
        builder: (tabContext) => AppScaffold(
          appBar: AppBar(
            title: Text(strings.centersTitle),
            leading: const BackButton(),
            actions: [
              PopupMenuButton<_CentersHubAction>(
                tooltip: strings.more,
                onSelected: (action) => _onAction(tabContext, action),
                itemBuilder: (context) => [
                  if (canUseTeacherOnly)
                    PopupMenuItem(
                      value: _CentersHubAction.create,
                      child: _MenuLabel(
                        icon: Icons.add_business_outlined,
                        label: strings.centerCreate,
                      ),
                    ),
                  if (canUseTeacherOnly)
                    PopupMenuItem(
                      value: _CentersHubAction.acceptInvitation,
                      child: _MenuLabel(
                        icon: Icons.vpn_key_outlined,
                        label: strings.centerAcceptInvite,
                      ),
                    ),
                  PopupMenuItem(
                    value: _CentersHubAction.refresh,
                    child: _MenuLabel(
                      icon: Icons.refresh_rounded,
                      label: strings.workspaceRetry,
                    ),
                  ),
                ],
              ),
            ],
          ),
          body: Column(
            children: [
              const Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16, 14, 16, 12),
                child: CenterSummaryHero(),
              ),
              TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelPadding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 14,
                ),
                tabs: [
                  Tab(text: strings.centerMyCenters),
                  if (canUseTeacherOnly) Tab(text: strings.centerRequests),
                  if (canUseTeacherOnly) Tab(text: strings.centerDiscover),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    CenterListTab(canUseTeacherOnly: canUseTeacherOnly),
                    if (canUseTeacherOnly) const CenterRequestsTab(),
                    if (canUseTeacherOnly) const CenterDiscoveryTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onAction(BuildContext context, _CentersHubAction action) async {
    final cubit = context.read<CentersCubit>();
    if (action == _CentersHubAction.refresh) {
      await cubit.loadCenters();
      return;
    }
    if (action == _CentersHubAction.create) {
      await context.push(AppRouter.kCenterCreate);
      if (context.mounted) await cubit.loadCenters();
      return;
    }
    final strings = AppLocalizations.of(context)!;
    final token = await showDialog<String>(
      context: context,
      builder: (_) => const _AcceptInvitationDialog(),
    );
    if (token == null || !context.mounted) return;
    await cubit.acceptInvitation(token);
    if (!context.mounted) return;
    final error = cubit.state.errorMessage;
    showAppSnackBar(
      context,
      message: error ?? strings.centerInvitationAccepted,
      type: error == null ? AppSnackBarType.success : AppSnackBarType.error,
    );
  }
}

enum _CentersHubAction { create, acceptInvitation, refresh }

class _MenuLabel extends StatelessWidget {
  const _MenuLabel({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 20),
      const SizedBox(width: 12),
      Flexible(child: Text(label)),
    ],
  );
}

class _AcceptInvitationDialog extends StatefulWidget {
  const _AcceptInvitationDialog();

  @override
  State<_AcceptInvitationDialog> createState() =>
      _AcceptInvitationDialogState();
}

class _AcceptInvitationDialogState extends State<_AcceptInvitationDialog> {
  final _formKey = GlobalKey<FormState>();
  final _tokenController = TextEditingController();

  @override
  void dispose() {
    _tokenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.centerInvitationAcceptTitle),
      content: Form(
        key: _formKey,
        child: AppTextField(
          controller: _tokenController,
          label: strings.centerInvitationTokenLabel,
          prefixIcon: Icons.vpn_key_outlined,
          textInputAction: TextInputAction.done,
          maxLength: 100,
          validator: (value) {
            final token = value?.trim() ?? '';
            if (token.isEmpty) return strings.fieldRequired;
            if (token.length > 100) return strings.fieldRequired;
            return null;
          },
          onFieldSubmitted: (_) => _submit(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.teamCancel),
        ),
        FilledButton.icon(
          onPressed: _submit,
          icon: const Icon(Icons.link_rounded),
          label: Text(strings.centerAcceptInvite),
        ),
      ],
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;
    Navigator.pop(context, _tokenController.text.trim());
  }
}
