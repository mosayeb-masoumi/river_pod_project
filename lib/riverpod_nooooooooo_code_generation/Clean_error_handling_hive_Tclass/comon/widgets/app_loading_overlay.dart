
import 'package:flutter/material.dart';

class AppLoadingOverlay extends StatelessWidget {

  final bool isLoading;
  final Widget child;

  const AppLoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ۱. محتوای اصلی صفحه
        child,

        // ۲. لایه لودینگ و قفل کردن صفحه در صورت نیاز
        if (isLoading) ...[
          const ModalBarrier(
            dismissible: false,
            color: Colors.black45, // پس‌زمینه نیمه‌شفاف
          ),
          const Center(
            child: CircularProgressIndicator(),
          ),
        ],
      ],
    );
  }
}
