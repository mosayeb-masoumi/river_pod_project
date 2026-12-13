import 'package:encrypt/encrypt.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../domain/repositories/i_encryption_key_store.dart';

class EncryptionKeyStoreImpl implements IEncryptionKeyStore {
  const EncryptionKeyStoreImpl(this._secureStorage);

  final FlutterSecureStorage _secureStorage;

  static const _keyName = 'login_pass_aes_key_v1';

  @override
  Future<String> getOrCreateKey() async {
    final existing = await _secureStorage.read(key: _keyName);
    if (existing != null) return existing;

    final generated = Key.fromSecureRandom(32).base64;
    await _secureStorage.write(key: _keyName, value: generated);
    return generated;
  }
}
