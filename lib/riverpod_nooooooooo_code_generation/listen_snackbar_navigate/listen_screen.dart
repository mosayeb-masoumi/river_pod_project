import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/listen_snackbar_navigate/listen_provider.dart' show AuthStatus, authProvider;

class ListenScreen extends ConsumerWidget {
  ListenScreen({super.key});

  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {



    ref.listen(authProvider, (previous, next) {
        if(next.status == AuthStatus.failure){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              // content: Text(next.errorMessage ?? 'خطایی رخ داد'),
              content: Text(next.errorMessage ?? next.errorMessage.toString()),
              backgroundColor: Colors.red,
            ),
          );
        }

        if(next.status == AuthStatus.success){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(next.errorMessage ?? 'ورود موفقیت امیز'),
              backgroundColor: Colors.red,
            ),
          );
        }
    },);

    final authState = ref.watch(authProvider);
    final isLoading = authState.status == AuthStatus.loading;



    return Scaffold(
      appBar: AppBar(title: const Text('ورود به حساب')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _usernameController,
              decoration:
                  const InputDecoration(labelText: 'نام کاربری (admin)'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'رمز عبور (1234)'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
                onPressed: () {
                  ref.read(authProvider.notifier).login(_usernameController.text, _passwordController.text);
                },
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('ورود'))
          ],
        ),
      ),
    );
  }
}
