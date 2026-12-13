import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/share_pref_secure_storage/data/repositories/encryption_impl.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/share_pref_secure_storage/data/repositories/encryption_key_store_impl.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/share_pref_secure_storage/domain/repositories/i_encryption.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/share_pref_secure_storage/domain/repositories/i_encryption_key_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/repositories/shared_preference_impl.dart';
import '../../domain/repositories/i_storage.dart';
import '../../domain/usecases/text_storage_usecases.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw StateError(
    'SharedPreferences باید در main.dart به ProviderScope تزریق شود.',
  );
});

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final encryptionProvider = Provider<IEncryption>((ref) {
  return EncryptionProviderImpl();
});

final encryptionKeyStoreProvider = Provider<IEncryptionKeyStore>((ref) {
  return EncryptionKeyStoreImpl(ref.watch(secureStorageProvider));
});


final storageProvider = Provider<IStorage>((ref) {
  return SharedPreferenceImpl(
    ref.watch(sharedPreferencesProvider),
    ref.watch(secureStorageProvider),
    ref.watch(encryptionProvider),
    ref.watch(encryptionKeyStoreProvider),
  );
});

final saveToPreferencesUsecaseProvider = Provider<SaveToPreferencesUsecase>(
      (ref) => SaveToPreferencesUsecase(ref.watch(storageProvider)),
);

final readFromPreferencesUsecaseProvider = Provider<ReadFromPreferencesUsecase>(
      (ref) => ReadFromPreferencesUsecase(ref.watch(storageProvider)),
);

final saveToSecureStorageUsecaseProvider = Provider<SaveToSecureStorageUsecase>(
      (ref) => SaveToSecureStorageUsecase(ref.watch(storageProvider)),
);

final readFromSecureStorageUsecaseProvider = Provider<ReadFromSecureStorageUsecase>(
      (ref) => ReadFromSecureStorageUsecase(ref.watch(storageProvider)),
);

final savePassUsecaseProvider = Provider<SavePassUsecase>(
      (ref) => SavePassUsecase(ref.watch(storageProvider)),
);

final readPassUsecaseProvider = Provider<ReadPassUsecase>(
      (ref) => ReadPassUsecase(ref.watch(storageProvider)),
);


class TextStorageState {
  const TextStorageState({
    this.isLoading = false,
    this.message,
    this.readValue,
  });

  final bool isLoading;
  final String? message;
  final String? readValue;
}

final textStorageProvider =
NotifierProvider<TextStorageNotifier, TextStorageState>(
  TextStorageNotifier.new,
);

class TextStorageNotifier extends Notifier<TextStorageState> {
  @override
  TextStorageState build() => const TextStorageState();

  Future<void> saveToPreferences(String value) async {
    if (state.isLoading) return;
    state = const TextStorageState(isLoading: true);
    try {
      await ref.read(saveToPreferencesUsecaseProvider)(value);
      state = const TextStorageState(
        message: 'متن در SharedPreferences ذخیره شد.',
      );
    } catch (error) {
      state = TextStorageState(message: 'خطا در ذخیره‌سازی: $error');
    }
  }

  Future<void> readFromPreferences() async {
    if (state.isLoading) return;
    state = const TextStorageState(isLoading: true);
    try {
      final value = await ref.read(readFromPreferencesUsecaseProvider)();
      state = TextStorageState(
        message: value == null
            ? 'هنوز متنی در SharedPreferences ذخیره نشده است.'
            : 'متن از SharedPreferences خوانده شد.',
        readValue: value,
      );
    } catch (error) {
      state = TextStorageState(message: 'خطا در خواندن متن: $error');
    }
  }

  Future<void> saveToSecureStorage(String value) async {
    if (state.isLoading) return;
    state = const TextStorageState(isLoading: true);
    try {
      await ref.read(saveToSecureStorageUsecaseProvider)(value);
      state = const TextStorageState(
        message: 'متن در FlutterSecureStorage ذخیره شد.',
      );
    } catch (error) {
      state = TextStorageState(message: 'خطا در ذخیره‌سازی امن: $error');
    }
  }

  Future<void> readFromSecureStorage() async {
    if (state.isLoading) return;
    state = const TextStorageState(isLoading: true);
    try {
      final value = await ref.read(readFromSecureStorageUsecaseProvider)();
      state = TextStorageState(
        message: value == null
            ? 'هنوز متنی در FlutterSecureStorage ذخیره نشده است.'
            : 'متن از FlutterSecureStorage خوانده شد.',
        readValue: value,
      );
    } catch (error) {
      state = TextStorageState(message: 'خطا در خواندن متن امن: $error');
    }
  }


  Future<void> saveLoginPassword(String password) async {
    if (state.isLoading) return;

    state = const TextStorageState(isLoading: true);
    try {
      await ref.read(savePassUsecaseProvider)(password);
      state = const TextStorageState(
        message: 'رمز ورود رمزگذاری و ذخیره شد.',
      );
    } catch (error) {
      state = TextStorageState(message: 'خطا در ذخیرهٔ رمز ورود: $error');
    }
  }

  Future<void> readLoginPassword() async {
    if (state.isLoading) return;

    state = const TextStorageState(isLoading: true);
    try {
      final password = await ref.read(readPassUsecaseProvider)();
      state = TextStorageState(
        message: password == null
            ? 'هنوز رمز ورودی ذخیره نشده است.'
            : 'رمز ورود خوانده و رمزگشایی شد.',
        readValue: password,
      );
    } catch (error) {
      state = TextStorageState(message: 'خطا در خواندن رمز ورود: $error');
    }
  }

}
