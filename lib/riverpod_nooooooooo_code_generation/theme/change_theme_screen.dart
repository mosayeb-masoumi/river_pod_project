import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/theme/theme_provider.dart';

class ChangeThemeScreen extends ConsumerWidget {
  const ChangeThemeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return Scaffold(
      appBar: AppBar(title: Text("toggle theme"),),
      body: Center(
        child: ElevatedButton(onPressed: () {
          ref.read(themeProvider.notifier).toggleTheme();
        }, child: Text("toggle theme")),
      ),
    );
  }


}
