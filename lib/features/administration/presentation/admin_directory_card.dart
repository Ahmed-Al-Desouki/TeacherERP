import 'package:flutter/material.dart';

import '../../../core/widgets/app_card.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/administration_models.dart';

class AdminDirectoryCard extends StatelessWidget {
  const AdminDirectoryCard({
    super.key,
    required this.center,
    required this.onLinkTeacher,
    required this.onOpen,
  });

  final AdminCenter center;
  final VoidCallback onLinkTeacher;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.apartment_rounded, color: scheme.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  center.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                tooltip: l10n.adminLinkTeacher,
                onPressed: onLinkTeacher,
                icon: const Icon(Icons.person_add_alt_1_rounded),
              ),
            ],
          ),
          if (center.address != null) ...[
            const SizedBox(height: 4),
            Text(center.address!, style: Theme.of(context).textTheme.bodySmall),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(
                Icons.person_outline_rounded,
                size: 17,
                color: scheme.secondary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.adminCenterOwnerAndTeachers(
                    center.ownerName ?? l10n.adminOwnerTeacher,
                    center.activeTeacherCount ?? 0,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
