import 'package:flutter/material.dart';

import '../../../core/widgets/app_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import 'center_discovery_tab.dart';

class DirectorySearchScreen extends StatelessWidget {
  const DirectorySearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.directoryTitle),
      ),
      body: const CenterDiscoveryTab(canRequestJoin: false),
    );
  }
}
