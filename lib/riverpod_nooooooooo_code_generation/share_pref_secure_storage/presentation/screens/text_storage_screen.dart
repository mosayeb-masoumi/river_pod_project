import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/shareSecureStorageProvider.dart';

class TextStorageScreen extends ConsumerStatefulWidget {
  const TextStorageScreen({super.key});

  @override
  ConsumerState<TextStorageScreen> createState() => _TextStorageScreenState();
}

class _TextStorageScreenState extends ConsumerState<TextStorageScreen> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  String? _textToSave() {
    final value = _textController.text.trim();
    if (value.isNotEmpty) return value;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ابتدا یک متن وارد کنید.')),
    );
    return null;
  }

  @override
  Widget build(BuildContext context) {
    // خود state را watch می‌کنیم تا نتیجهٔ عملیات در صفحه نمایش داده شود.
    final storageState = ref.watch(textStorageProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('ذخیره‌سازی متن')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _textController,
            decoration: const InputDecoration(
              labelText: 'متن موردنظر',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: storageState.isLoading
                ? null
                : () {
              final value = _textToSave();
              if (value != null) {
                ref.read(textStorageProvider.notifier)
                    .saveToPreferences(value);
              }
            },
            child: const Text('۱. ذخیره با SharedPreferences'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: storageState.isLoading
                ? null
                : () {
              ref.read(textStorageProvider.notifier)
                  .readFromPreferences();
            },
            child: const Text('۲. خواندن از SharedPreferences'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: storageState.isLoading
                ? null
                : () {
              final value = _textToSave();
              if (value != null) {
                ref.read(textStorageProvider.notifier)
                    .saveToSecureStorage(value);
              }
            },
            child: const Text('۳. ذخیره با FlutterSecureStorage'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: storageState.isLoading
                ? null
                : () {
              ref.read(textStorageProvider.notifier)
                  .readFromSecureStorage();
            },
            child: const Text('۴. خواندن از FlutterSecureStorage'),
          ),

          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: storageState.isLoading
                ? null
                : () {
              final password = _textToSave();
              if (password != null) {
                ref.read(textStorageProvider.notifier)
                    .saveLoginPassword(password);
              }
            },
            child: const Text('۵. رمزگذاری و ذخیرهٔ رمز ورود'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: storageState.isLoading
                ? null
                : () {
              ref.read(textStorageProvider.notifier)
                  .readLoginPassword();
            },
            child: const Text('۶. خواندن و رمزگشایی رمز ورود'),
          ),

          const SizedBox(height: 24),
          if (storageState.isLoading)
            const Center(child: CircularProgressIndicator()),
          if (storageState.message != null) ...[
            const SizedBox(height: 12),
            Text(storageState.message!),
          ],
          if (storageState.readValue != null) ...[
            const SizedBox(height: 12),
            const Text('مقدار خوانده‌شده:'),
            SelectableText(storageState.readValue!),
          ],
        ],
      ),
    );
  }
}
