import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/utils/show_snack_bar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_qr_code.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/center_models.dart';
import 'centers_cubit.dart';
import 'widgets/center_common_widgets.dart';

class CenterListTab extends StatefulWidget {
  const CenterListTab({super.key, required this.canUseTeacherOnly});
  final bool canUseTeacherOnly;

  @override
  State<CenterListTab> createState() => _CenterListTabState();
}

class _CenterListTabState extends State<CenterListTab> {
  @override
  void initState() {
    super.initState();
    context.read<CentersCubit>().loadCenters();
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<CentersCubit, CentersState>(
    builder: (context, state) {
      if (state.centersStatus == CenterContentStatus.loading &&
          state.centers.isEmpty) {
        return const CenterLoadingList();
      }
      if (state.centersStatus == CenterContentStatus.failure &&
          state.centers.isEmpty) {
        return _CenterEmpty(
          message: state.centersError ?? '',
          retry: context.read<CentersCubit>().loadCenters,
        );
      }
      if (state.centers.isEmpty) {
        return _CenterEmpty(
          message: AppLocalizations.of(context)!.centerNoCenters,
          retry: widget.canUseTeacherOnly
              ? () => context.push(AppRouter.kCenterCreate)
              : null,
          empty: true,
        );
      }
      return RefreshIndicator(
        onRefresh: context.read<CentersCubit>().loadCenters,
        child: ListView.separated(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 24),
          itemCount: state.centers.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) => _CenterCard(
            center: state.centers[index],
            canManage: widget.canUseTeacherOnly,
          ),
        ),
      );
    },
  );
}

class _CenterCard extends StatelessWidget {
  const _CenterCard({required this.center, required this.canManage});
  final CenterProfile center;
  final bool canManage;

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
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  center.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (center.isOwner && canManage)
                PopupMenuButton<String>(
                  onSelected: (action) async {
                    if (action == 'edit') {
                      await context.push(
                        '${AppRouter.kCenters}/${center.id}/edit',
                        extra: center,
                      );
                      if (context.mounted) await cubit.loadCenters();
                    }
                    if (action == 'invite') {
                      await cubit.createInvitation(center.id);
                      if (!context.mounted) return;
                      final invitation = cubit.state.invitation;
                      if (invitation == null) {
                        showAppSnackBar(
                          context,
                          message:
                              cubit.state.errorMessage ??
                              strings.authGenericErrorTitle,
                          type: AppSnackBarType.error,
                        );
                      } else {
                        await showDialog<void>(
                          context: context,
                          builder: (_) =>
                              _InvitationDialog(invitation: invitation),
                        );
                        cubit.clearInvitation();
                      }
                    }
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: 'edit',
                      child: Text(strings.centerEdit),
                    ),
                    PopupMenuItem(
                      value: 'invite',
                      child: Text(strings.centerIssueInvite),
                    ),
                  ],
                ),
            ],
          ),
          if (center.address?.isNotEmpty == true) ...[
            const SizedBox(height: 10),
            _DetailLine(
              icon: Icons.location_on_outlined,
              text: center.address!,
            ),
          ],
          const SizedBox(height: 10),
          _DetailLine(
            icon: Icons.radar_rounded,
            text: '${strings.centerRadius}: ${center.geofenceRadiusMeters}',
          ),
        ],
      ),
    );
  }
}

class _InvitationDialog extends StatelessWidget {
  const _InvitationDialog({required this.invitation});
  final CenterInvitation invitation;
  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(strings.centerInvitationCreated),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: AppQrCode(
              data: invitation.token,
              label: strings.centerInvitationCreated,
              fileName: 'center-invitation-qr',
              compact: true,
              size: 140,
            ),
          ),
          SelectableText(invitation.token),
          const SizedBox(height: 12),
          Text(
            '${strings.centerInvitationExpires}: ${MaterialLocalizations.of(context).formatMediumDate(invitation.expiresAtUtc.toLocal())}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
      actions: [
        TextButton.icon(
          onPressed: () async {
            try {
              await Clipboard.setData(ClipboardData(text: invitation.token));
            } catch (_) {
              if (!context.mounted) return;
              showAppSnackBar(
                context,
                message: strings.centerCopyFailed,
                type: AppSnackBarType.error,
              );
              return;
            }
            if (!context.mounted) return;
            showAppSnackBar(
              context,
              message: strings.centerTokenCopied,
              type: AppSnackBarType.success,
            );
          },
          icon: const Icon(Icons.copy_rounded),
          label: Text(strings.centerCopyToken),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.teamCancel),
        ),
      ],
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({required this.icon, required this.text});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(
        icon,
        size: 17,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      const SizedBox(width: 7),
      Expanded(child: Text(text, style: Theme.of(context).textTheme.bodySmall)),
    ],
  );
}

class _CenterEmpty extends StatelessWidget {
  const _CenterEmpty({
    required this.message,
    required this.retry,
    this.empty = false,
  });
  final String message;
  final VoidCallback? retry;
  final bool empty;
  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              empty ? Icons.apartment_rounded : Icons.cloud_off_rounded,
              size: 42,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            if (retry != null) ...[
              const SizedBox(height: 14),
              FilledButton(
                onPressed: retry,
                child: Text(
                  empty ? strings.centerCreate : strings.workspaceRetry,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
