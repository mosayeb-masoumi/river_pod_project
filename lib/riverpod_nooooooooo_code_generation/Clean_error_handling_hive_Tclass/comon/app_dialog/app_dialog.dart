import 'package:flutter/material.dart';

class AppDialogs {
  AppDialogs._();

  static Future<void> success(
      BuildContext context, {
        required String message,
      }) {
    return _show(
      context,
      title: 'موفقیت',
      message: message,
      icon: Icons.check_circle_outline,
      iconColor: Colors.green,
    );
  }

  static Future<void> warning(
      BuildContext context, {
        required String message,
      }) {
    return _show(
      context,
      title: 'هشدار',
      message: message,
      icon: Icons.warning_amber_rounded,
      iconColor: Colors.orange,
    );
  }

  static Future<void> error(
      BuildContext context, {
        required String message,
        VoidCallback? onRetry,
      }) {
    return _show(
      context,
      title: 'خطا',
      message: message,
      icon: Icons.error_outline,
      iconColor: Colors.red,
      onRetry: onRetry,
    );
  }

  static Future<void> _show(
      BuildContext context, {
        required String title,
        required String message,
        required IconData icon,
        required Color iconColor,
        VoidCallback? onRetry,
      }) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Row(
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(width: 8),
            Text(title),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('بستن'),
          ),
          if (onRetry != null)
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                onRetry();
              },
              child: const Text('تلاش دوباره'),
            ),
        ],
      ),
    );
  }
}
