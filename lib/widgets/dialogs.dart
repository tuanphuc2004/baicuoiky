import 'package:flutter/material.dart';

Future<void> showAuthDialog(
  BuildContext context, {
  required String title,
  required String message,
  bool success = true,
}) async {
  final color = success ? Colors.green : Theme.of(context).colorScheme.error;
  final icon = success ? Icons.check_circle : Icons.error_outline;

  return showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 8),
          Expanded(child: Text(title)),
        ],
      ),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Đóng'),
        ),
      ],
    ),
  );
} 