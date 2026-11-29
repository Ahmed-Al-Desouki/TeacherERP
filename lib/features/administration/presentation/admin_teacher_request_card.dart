import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_formatters.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/administration_models.dart';
import '../../workspace/presentation/workspace_cubit.dart';
import 'administration_cubit.dart';

class AdminTeacherRequestCard extends StatelessWidget {
  const AdminTeacherRequestCard({super.key, required this.request});

  final AdminTeacherRequest request;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final statusLabel = _statusLabel(l10n, request.status);
    final tone = switch (request.status) {
      'Pending' => StatusBadgeTone.warning,
      'Approved' => StatusBadgeTone.success,
      'Rejected' => StatusBadgeTone.error,
      _ => StatusBadgeTone.neutral,
    };
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: scheme.primaryContainer,
                child: Icon(Icons.school_outlined, color: scheme.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.fullName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      request.email,
                      textDirection: TextDirection.ltr,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              StatusBadge(
                label: statusLabel,
                tone: tone,
                icon: request.isPending
                    ? Icons.hourglass_top_rounded
                    : Icons.check_circle_outline_rounded,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _MetaChip(icon: Icons.menu_book_outlined, label: request.subject),
              _MetaChip(
                icon: Icons.schedule_rounded,
                label: AppFormatters.dateTime(
                  request.createdAtUtc.toLocal(),
                  locale: Localizations.localeOf(context),
                ),
              ),
            ],
          ),
          if (request.note?.trim().isNotEmpty == true) ...[
            const SizedBox(height: 10),
            Text(
              '${l10n.adminRequestNote}: ${request.note}',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
          if (request.isPending) ...[
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FilledButton.icon(
                    onPressed: () => _approve(context),
                    icon: const Icon(Icons.check_rounded),
                    label: Text(l10n.adminApproveTeacher),
                  ),
                  PopupMenuButton<String>(
                    tooltip: l10n.more,
                    onSelected: (action) {
                      if (action == 'reject') _reject(context);
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'reject',
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            Icons.close_rounded,
                            color: scheme.error,
                          ),
                          title: Text(l10n.adminRejectTeacher),
                        ),
                      ),
                    ],
                    child: const Padding(
                      padding: EdgeInsetsDirectional.all(10),
                      child: Icon(Icons.more_vert_rounded),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _statusLabel(AppLocalizations l10n, String status) => switch (status) {
    'Pending' => l10n.adminRequestsPending,
    'Approved' => l10n.adminRequestsApproved,
    'Rejected' => l10n.adminRequestsRejected,
    'Expired' => l10n.adminRequestsExpired,
    _ => status,
  };

  Future<void> _approve(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.verified_user_outlined),
        title: Text(l10n.adminApproveTeacher),
        content: Text(l10n.adminConfirmApprove),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.teamCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.adminApproveTeacher),
          ),
        ],
      ),
    );
    if (!context.mounted || approved != true) return;
    final done = await context
        .read<AdministrationCubit>()
        .approveTeacherRequest(request.id);
    if (!context.mounted) return;
    if (done) _refreshDashboard(context);
    showAppSnackBar(
      context,
      message: done
          ? l10n.adminTeacherApproved
          : context.read<AdministrationCubit>().state.errorMessage ??
                l10n.authGenericError,
      type: done ? AppSnackBarType.success : AppSnackBarType.error,
    );
  }

  Future<void> _reject(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final reason = await showDialog<String?>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.assignment_return_outlined),
        title: Text(l10n.adminRejectTeacher),
        content: AppTextField(
          controller: controller,
          label: l10n.adminRejectReason,
          hint: l10n.adminRejectReasonHint,
          maxLength: 300,
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.teamCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: Text(l10n.adminRejectTeacher),
          ),
        ],
      ),
    );
    controller.dispose();
    if (!context.mounted || reason == null) return;
    final done = await context.read<AdministrationCubit>().rejectTeacherRequest(
      request.id,
      reason: reason,
    );
    if (!context.mounted) return;
    if (done) _refreshDashboard(context);
    showAppSnackBar(
      context,
      message: done
          ? l10n.adminTeacherRejected
          : context.read<AdministrationCubit>().state.errorMessage ??
                l10n.authGenericError,
      type: done ? AppSnackBarType.success : AppSnackBarType.error,
    );
  }

  void _refreshDashboard(BuildContext context) {
    context.read<WorkspaceCubit>().load(
      administrator: true,
      teacherDashboardEnabled: false,
      tenantWorkspaceEnabled: false,
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16),
      label: Text(label),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
