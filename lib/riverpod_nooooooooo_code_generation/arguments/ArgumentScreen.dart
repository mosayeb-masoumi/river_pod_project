
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/arguments/argument_provider.dart';

class ArgumentScreen extends ConsumerStatefulWidget {
  const ArgumentScreen({super.key});



  @override
  ConsumerState<ConsumerStatefulWidget> createState()  => _ArgumentScreenState();
}

class _ArgumentScreenState  extends ConsumerState<ArgumentScreen> {
  bool _isInit = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInit) {
      // ۱. گرفتن آرگومان‌های ارسالی از Navigator.pushNamed
      final args = ModalRoute.of(context)?.settings.arguments;

      if (args != null && args is Map<String, dynamic>) {
        // ۲. ریختن داده‌ها به درون Provider کلاس B
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(argumentProvider.notifier).setInitialData(args);
        });
      }
      _isInit = true;
    }
  }

  @override
  Widget build(BuildContext context) {

    final argumentData = ref.watch(argumentProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('صفحه آرگومان‌ها (Class B)')),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('نام: ${argumentData['name'] ?? 'نامشخص'}', style: const TextStyle(fontSize: 18)),
            Text('ایمیل: ${argumentData['email'] ?? 'نامشخص'}', style: const TextStyle(fontSize: 18)),
            Text('سن: ${argumentData['age'] ?? 'نامشخص'}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),

            // دکمه‌ای برای تغییر دادن داده‌ها و تست آپدیت UI
            ElevatedButton(
              onPressed: () {
                // صدا زدن متد تغییرات در Notifier
                ref.read(argumentProvider.notifier).updateData(
                  name: 'سارا احمدی',
                  email: 'sara@example.com',
                  age: 30,
                );
              },
              child: const Text('تغییر اطلاعات و بروزرسانی UI'),
            ),
          ],
        ),
      ),
    );
  }

}
