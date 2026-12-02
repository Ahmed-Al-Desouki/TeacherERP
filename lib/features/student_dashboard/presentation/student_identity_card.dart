import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:smart_teacher_erp/features/student_dashboard/domain/student_dashboard_models.dart';
import 'student_identity_card_faces.dart';

class StudentIdentityCard extends StatefulWidget {
  const StudentIdentityCard({
    super.key,
    required this.card,
    this.isOffline = false,
  });

  final StudentCardData card;
  final bool isOffline;

  @override
  State<StudentIdentityCard> createState() => _StudentIdentityCardState();
}

class _StudentIdentityCardState extends State<StudentIdentityCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flipController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 460),
  );

  void _flip() {
    if (MediaQuery.disableAnimationsOf(context)) {
      _flipController.value = _flipController.value >= .5 ? 0 : 1;
      return;
    }
    if (_flipController.status == AnimationStatus.completed) {
      _flipController.reverse();
    } else {
      _flipController.forward();
    }
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.disableAnimationsOf(context);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.25;
    return Align(
      alignment: AlignmentDirectional.center,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: AspectRatio(
          aspectRatio: largeText ? 1.65 : 2.1,
          child: AnimatedBuilder(
            animation: _flipController,
            builder: (context, _) {
              final angle = disabled
                  ? (_flipController.value >= .5 ? math.pi : 0.0)
                  : _flipController.value * math.pi;
              final showBack = angle >= math.pi / 2;
              return GestureDetector(
                onTap: _flip,
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, .0012)
                    ..rotateY(showBack ? angle - math.pi : angle),
                  child: showBack
                      ? StudentCardBack(card: widget.card)
                      : StudentCardFront(
                          card: widget.card,
                          isOffline: widget.isOffline,
                        ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
