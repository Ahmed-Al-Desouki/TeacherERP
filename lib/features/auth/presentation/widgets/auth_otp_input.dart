import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_semantic_colors.dart';

class AuthOtpInput extends StatefulWidget {
  const AuthOtpInput({
    super.key,
    required this.controller,
    required this.label,
    required this.isVerified,
    this.validator,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String label;
  final bool isVerified;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<AuthOtpInput> createState() => _AuthOtpInputState();
}

class _AuthOtpInputState extends State<AuthOtpInput>
    with SingleTickerProviderStateMixin {
  late final FocusNode _focusNode;
  late final AnimationController _verificationAnimation;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode()..addListener(_handleFocus);
    _verificationAnimation = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );
    if (widget.isVerified) _verificationAnimation.value = 1;
  }

  @override
  void didUpdateWidget(covariant AuthOtpInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.isVerified && widget.isVerified) {
      _verificationAnimation.forward(from: 0);
    } else if (oldWidget.isVerified && !widget.isVerified) {
      _verificationAnimation.reset();
    }
  }

  void _handleFocus() => setState(() {});

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocus)
      ..dispose();
    _verificationAnimation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final value = widget.controller.text;
    final selectedIndex = value.length.clamp(0, 5);
    return FormField<String>(
      initialValue: value,
      validator: widget.validator,
      builder: (fieldState) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            label: widget.label,
            textField: true,
            child: GestureDetector(
              onTap: _focusNode.requestFocus,
              child: SizedBox(
                height: 64,
                child: Stack(
                  alignment: AlignmentDirectional.center,
                  children: [
                    Opacity(
                      opacity: 0.015,
                      child: TextField(
                        controller: widget.controller,
                        focusNode: _focusNode,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        textDirection: TextDirection.ltr,
                        autofillHints: const [AutofillHints.oneTimeCode],
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(6),
                        ],
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          counterText: '',
                        ),
                        onChanged: (input) {
                          setState(() {});
                          fieldState.didChange(input);
                          widget.onChanged?.call(input);
                        },
                        onSubmitted: widget.onSubmitted,
                      ),
                    ),
                    IgnorePointer(
                      child: AnimatedBuilder(
                        animation: _verificationAnimation,
                        builder: (context, _) {
                          final reduceMotion = MediaQuery.of(
                            context,
                          ).disableAnimations;
                          final progress = widget.isVerified
                              ? reduceMotion
                                    ? 1.0
                                    : Curves.easeInOutCubic.transform(
                                        _verificationAnimation.value,
                                      )
                              : 0.0;
                          return Stack(
                            alignment: AlignmentDirectional.center,
                            children: [
                              Opacity(
                                opacity: 1 - progress,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    for (var index = 0; index < 6; index++)
                                      _OtpCell(
                                        value: index < value.length
                                            ? value[index]
                                            : '',
                                        isActive:
                                            _focusNode.hasFocus &&
                                            index == selectedIndex &&
                                            !widget.isVerified,
                                        progress: progress,
                                        index: index,
                                        colorScheme: theme.colorScheme,
                                        textStyle: theme.textTheme.titleLarge,
                                      ),
                                  ],
                                ),
                              ),
                              if (widget.isVerified)
                                Transform.scale(
                                  scale: Curves.elasticOut.transform(progress),
                                  child: Opacity(
                                    opacity: progress,
                                    child: Icon(
                                      Icons.check_circle_rounded,
                                      color: theme
                                          .extension<AppSemanticColors>()!
                                          .success,
                                      size: 42,
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (fieldState.hasError) ...[
            const SizedBox(height: 4),
            Text(
              fieldState.errorText!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _OtpCell extends StatelessWidget {
  const _OtpCell({
    required this.value,
    required this.isActive,
    required this.progress,
    required this.index,
    required this.colorScheme,
    required this.textStyle,
  });

  final String value;
  final bool isActive;
  final double progress;
  final int index;
  final ColorScheme colorScheme;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final angle = (math.pi * 2 / 6) * index + progress * math.pi * 3;
    final orbitRadius = math.sin(progress * math.pi) * 34;
    return Transform.translate(
      offset: Offset(
        math.cos(angle) * orbitRadius,
        math.sin(angle) * orbitRadius,
      ),
      child: Transform.rotate(
        angle: progress * (index.isEven ? 1.0 : -1.0),
        child: Transform.scale(
          scale: 1 - (progress * 0.35),
          child: Container(
            width: 42,
            height: 54,
            alignment: AlignmentDirectional.center,
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isActive
                    ? colorScheme.primary
                    : colorScheme.outlineVariant,
                width: isActive ? 1.6 : 1,
              ),
            ),
            child: Text(value, style: textStyle),
          ),
        ),
      ),
    );
  }
}
