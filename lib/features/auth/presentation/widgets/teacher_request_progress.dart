import 'package:flutter/material.dart';

import '../../../../core/theme/app_gradients.dart';

class TeacherRequestProgress extends StatelessWidget {
  const TeacherRequestProgress({super.key, required this.activeStep});

  final int activeStep;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: List.generate(3, (index) {
        final active = index <= activeStep;
        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 5,
            margin: EdgeInsetsDirectional.only(end: index == 2 ? 0 : 8),
            decoration: BoxDecoration(
              gradient: active ? AppGradients.authHero : null,
              color: active ? null : scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(99),
            ),
          ),
        );
      }),
    );
  }
}
