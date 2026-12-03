import 'package:flutter/material.dart';

import 'app_card.dart';

class AppQuickAction {
  const AppQuickAction({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.accent,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final Color? accent;
}

class AppQuickActionGrid extends StatelessWidget {
  const AppQuickActionGrid({super.key, required this.actions, this.padding})
    : assert(actions.length == 4);

  final List<AppQuickAction> actions;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) => GridView.builder(
    padding: padding,
    itemCount: actions.length,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.15,
    ),
    itemBuilder: (context, index) {
      final action = actions[index];
      final color = action.accent ?? Theme.of(context).colorScheme.primary;
      return AppCard(
        onTap: action.onPressed,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Icon(action.icon, color: color, size: 22),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              action.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              softWrap: true,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ],
        ),
      );
    },
  );
}
