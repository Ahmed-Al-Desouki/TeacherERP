import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/core/widgets/status_badge.dart';
import 'package:smart_teacher_erp/features/account_settings/presentation/account_connectivity_cubit.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class AccountConnectivityCard extends StatelessWidget {
  const AccountConnectivityCard({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return BlocBuilder<AccountConnectivityCubit, AccountConnectivityState>(
      builder: (context, state) {
        final checking = state.status == AccountConnectivityStatus.checking;
        final label = switch (state.status) {
          AccountConnectivityStatus.idle => strings.connectivityNotChecked,
          AccountConnectivityStatus.checking => strings.connectivityChecking,
          AccountConnectivityStatus.available => strings.connectivityAvailable,
          AccountConnectivityStatus.unavailable =>
            strings.connectivityUnavailable,
        };
        final tone = switch (state.status) {
          AccountConnectivityStatus.idle => StatusBadgeTone.info,
          AccountConnectivityStatus.checking => StatusBadgeTone.info,
          AccountConnectivityStatus.available => StatusBadgeTone.success,
          AccountConnectivityStatus.unavailable => StatusBadgeTone.warning,
        };
        final icon = switch (state.status) {
          AccountConnectivityStatus.idle => Icons.cloud_outlined,
          AccountConnectivityStatus.checking => Icons.sync_rounded,
          AccountConnectivityStatus.available => Icons.cloud_done_outlined,
          AccountConnectivityStatus.unavailable => Icons.cloud_off_outlined,
        };
        return AppCard(
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: theme.colorScheme.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.connectivityTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (checking)
                      Semantics(
                        label: label,
                        child: ExcludeSemantics(
                          child: Shimmer.fromColors(
                            baseColor:
                                theme.colorScheme.surfaceContainerHighest,
                            highlightColor: theme.colorScheme.surface,
                            child: Container(
                              width: 132,
                              height: 24,
                              decoration: BoxDecoration(
                                color:
                                    theme.colorScheme.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),
                      )
                    else
                      StatusBadge(label: label, tone: tone),
                    if (state.checkedAt != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        strings.connectivityLastChecked(
                          DateFormat.jm(
                            Localizations.localeOf(context).toString(),
                          ).format(state.checkedAt!),
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              IconButton(
                tooltip: strings.connectivityCheckNow,
                onPressed: checking
                    ? null
                    : () => context.read<AccountConnectivityCubit>().check(),
                icon: checking
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
        );
      },
    );
  }
}
