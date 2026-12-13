import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/entities/profile_entity.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/presentation/providers/hive_profile_provider.dart';
import 'package:uuid/uuid.dart';


class HiveProfileScreen extends ConsumerStatefulWidget {
  const HiveProfileScreen({super.key});

  @override
  ConsumerState<HiveProfileScreen> createState() => _HiveProfileScreenState();
}

class _HiveProfileScreenState extends ConsumerState<HiveProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _booksController = TextEditingController();

  String? _editingId;
  bool _busy = false;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _booksController.dispose();
    super.dispose();
  }

  void _edit(ProfileEntity profile) {
    setState(() {
      _editingId = profile.id;
      _nameController.text = profile.name;
      _ageController.text = profile.age.toString();
      _booksController.text = profile.books.join('، ');
    });
  }

  void _resetForm() {
    _nameController.clear();
    _ageController.clear();
    _booksController.clear();
    setState(() => _editingId = null);
  }

  List<String> _parseBooks(String input) => input
      .split(RegExp(r'[,،]'))
      .map((book) => book.trim())
      .where((book) => book.isNotEmpty)
      .toList();

  Future<void> _save() async {
    if (_busy || !_formKey.currentState!.validate()) return;

    final profile = ProfileEntity(
      id: _editingId ?? const Uuid().v4(),
      name: _nameController.text.trim(),
      age: int.parse(_ageController.text.trim()),
      books: _parseBooks(_booksController.text),
    );

    setState(() => _busy = true);
    try {
      await ref.read(hiveProfileProvider.notifier).addOrUpdate(profile);
      if (!mounted) return;

      _resetForm();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('پروفایل ذخیره شد')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطا در ذخیره: $error')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete(ProfileEntity profile) async {
    if (_busy) return;
    setState(() => _busy = true);

    try {
      await ref.read(hiveProfileProvider.notifier).deleteProfile(profile.id);
      if (!mounted) return;

      if (_editingId == profile.id) _resetForm();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('پروفایل حذف شد')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطا در حذف: $error')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profiles = ref.watch(hiveProfileProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('پروفایل‌ها')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _editingId == null ? 'پروفایل جدید' : 'ویرایش پروفایل',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'نام'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'نام را وارد کنید'
                      : null,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _ageController,
                  decoration: const InputDecoration(labelText: 'سن'),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    final age = int.tryParse(value?.trim() ?? '');
                    return age == null || age < 0
                        ? 'سن معتبر وارد کنید'
                        : null;
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _booksController,
                  decoration: const InputDecoration(
                    labelText: 'کتاب‌ها',
                    hintText: 'شازده کوچولو، بوف کور',
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _busy ? null : _save,
                  child: Text(_editingId == null ? 'ذخیره' : 'ثبت ویرایش'),
                ),
                if (_editingId != null)
                  TextButton(
                    onPressed: _busy ? null : _resetForm,
                    child: const Text('انصراف از ویرایش'),
                  ),
              ],
            ),
          ),
          const Divider(height: 40),
          Text(
            'پروفایل‌های ذخیره‌شده',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          if (profiles.isEmpty)
            const Text('هنوز پروفایلی ذخیره نشده است.'),
          for (final profile in profiles)
            Card(
              key: ValueKey(profile.id),
              child: ListTile(
                title: Text(profile.name),
                subtitle: Text(
                  'سن: ${profile.age}\n'
                      'کتاب‌ها: ${profile.books.isEmpty ? 'ندارد' : profile.books.join('، ')}',
                ),
                isThreeLine: true,
                trailing: Wrap(
                  children: [
                    IconButton(
                      tooltip: 'ویرایش',
                      onPressed: _busy ? null : () => _edit(profile),
                      icon: const Icon(Icons.edit),
                    ),
                    IconButton(
                      tooltip: 'حذف',
                      onPressed: _busy ? null : () => _delete(profile),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
