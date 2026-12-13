import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/timer/timer_provider.dart';

class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مثال تایمر ۱۰ ثانیه‌ای'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'این متن کامپوننت بالایی است و اصلاً rebuild نمی‌شود.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),


            // ۱. ویجت مستقل نمایش ثانیه‌ها (فقط این بخش هر ثانیه rebuild می‌شود)
            const TimerDisplay(),

            const SizedBox(height: 24),

            // ۲. دکمه‌های کنترل
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Consumer(builder: (context, ref, child) {
                  return ElevatedButton(onPressed: () {
                    ref.read(timerProvider.notifier).startTimer();
                  }, child: const Text('شروع تایمر'));
                },),

                const SizedBox(width: 12),

                Consumer(builder: (context, ref, child) {
                  return OutlinedButton(onPressed: () {
                    ref.read(timerProvider.notifier).resetTimer();
                  }, child:  const Text('ریست'),);
                },)

              ],
            )

          ],
        ),
      ),
    );
  }
}

class TimerDisplay extends ConsumerWidget{
  const TimerDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seconds = ref.watch(timerProvider);
    debugPrint('==> فقط TimerDisplay Rebuild شد (ثانیه: $seconds)');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      decoration: BoxDecoration(
        color: seconds == 0 ? Colors.red.shade100 : Colors.blue.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: seconds == 0 ? Colors.red : Colors.blue,
          width: 2,
        ),
      ),
      child: Text(
        '$seconds ثانیه',
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: seconds == 0 ? Colors.red : Colors.blue.shade900,
        ),
      ),
    );
  }

}
