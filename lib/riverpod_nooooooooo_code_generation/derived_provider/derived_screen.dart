import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/derived_provider/derived_provider.dart';

class DerivedScreen extends ConsumerWidget {
  const DerivedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final fullName = ref.watch(fullNameProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Derived Provider"),) ,
      body: Center(
        child: Text(fullName),
      ),
    );
  }


}
