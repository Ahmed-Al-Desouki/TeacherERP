import 'package:flutter/material.dart';

import '../../../core/widgets/app_link.dart';
import '../../../l10n/app_localizations.dart';

class GroupCodeValue extends StatelessWidget {
  const GroupCodeValue({
    super.key,
    required this.label,
    required this.value,
    required this.onCopy,
  });

  final String label;
  final String value;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(value.trim());
    final isWebLink =
        uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
    if (isWebLink) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: AppLink(label: label, url: value, showCard: false),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelMedium),
                const SizedBox(height: 3),
                SelectableText(
                  value,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: AppLocalizations.of(context)!.groupJoinCopied,
            onPressed: onCopy,
            icon: const Icon(Icons.copy_rounded),
          ),
        ],
      ),
    );
  }
}
