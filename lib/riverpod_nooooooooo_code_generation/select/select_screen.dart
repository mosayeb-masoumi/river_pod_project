
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/select/select_provider.dart';


class SelectScreen extends ConsumerWidget {
  const SelectScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // با select می‌گوییم: فقط تغییرات فیلد age برای من مهم است!

    //نکته کلیدی: اگر متد changeCity صدا زده شود، نام شهر تغییر می‌کند؛
    // اما ویجت AgeDisplayWidget اصلاً Rebuild نمی‌شود چون مقدار age فرقی نکرده است.
    // این کار سرعت و عملکرد برنامه را بالا می‌برد.

    final age = ref.watch(selectProfileProvider.select((profile) => profile.age,));
    // final city = ref.watch(selectProfileProvider.select((profile) => profile.city,));

    return Scaffold(
      appBar: AppBar(title: Text("Derived Provider"),) ,
      body: Center(
        child: Column(
          children: [
            Text("age is $age"),
            ElevatedButton(onPressed: () {
              ref.read(selectProfileProvider.notifier).changeCity('yazd');
            }, child: Text("Change city")),

            // Text(
            //     "city is $city"
            // ),
          ],
        ),
      ),
    );
  }
}
