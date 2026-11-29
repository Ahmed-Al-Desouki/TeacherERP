import 'package:flutter/material.dart';

class AppLanguageSelector extends StatelessWidget {
  const AppLanguageSelector({
    super.key,
    required this.locale,
    required this.tooltip,
    required this.onSelected,
  });

  final Locale locale;
  final String tooltip;
  final ValueChanged<Locale> onSelected;

  @override
  Widget build(BuildContext context) => PopupMenuButton<Locale>(
    tooltip: tooltip,
    initialValue: locale,
    icon: const Icon(Icons.language_outlined),
    onSelected: onSelected,
    itemBuilder: (context) => const [
      PopupMenuItem<Locale>(value: Locale('ar'), child: Text('العربية')),
      PopupMenuItem<Locale>(value: Locale('en'), child: Text('English')),
    ],
  );
}
