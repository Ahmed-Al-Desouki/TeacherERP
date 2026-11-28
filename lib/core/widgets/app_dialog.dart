import 'package:flutter/material.dart';

Future<T?> showAppDialog<T>({
  required BuildContext context,
  required Widget title,
  required Widget content,
  List<Widget> actions = const [],
  bool barrierDismissible = true,
}) => showDialog<T>(
  context: context,
  barrierDismissible: barrierDismissible,
  builder: (context) => AlertDialog(
    title: title,
    content: content,
    actions: actions,
    scrollable: true,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
);
