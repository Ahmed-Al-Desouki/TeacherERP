import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_teacher_erp/core/widgets/app_card.dart';
import 'package:smart_teacher_erp/features/audit/domain/audit_models.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

Future<void> showAuditDetailSheet(
  BuildContext context,
  AuditEntry entry,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final rows = <(String, String)>[
      (l10n.auditAction, entry.action),
      (l10n.auditActor, entry.actorName ?? l10n.auditSystem),
      if (entry.targetName != null) (l10n.auditTarget, entry.targetName!),
      (
        l10n.auditCreatedAt,
        DateFormat.yMMMd(locale).add_jm().format(entry.createdAt),
      ),
    ];
    if (entry.reason != null && entry.reason!.trim().isNotEmpty)
      rows.add((l10n.auditReason, entry.reason!.trim()));
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          20,
          8,
          20,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.auditDetailsTitle, style: theme.textTheme.titleLarge),
              const SizedBox(height: 16),
              for (final (label, value) in rows)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 4),
                        SelectableText(value, style: theme.textTheme.bodyLarge),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  },
);
