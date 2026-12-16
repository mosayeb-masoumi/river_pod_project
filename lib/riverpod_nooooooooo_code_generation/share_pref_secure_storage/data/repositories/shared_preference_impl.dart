import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/share_pref_secure_storage/domain/local_storage_keys.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/share_pref_secure_storage/domain/repositories/i_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/repositories/i_encryption.dart';

class SharedPreferenceImpl implements IStorage {
  const SharedPreferenceImpl(
    this._sharedPreference,
    this._secureStorage,
    // this._encryption,
    // this._keyStore,
  );

  final SharedPreferences _sharedPreference;
  final FlutterSecureStorage _secureStorage;
  // final IEncryption _encryption;
  // final IEncryptionKeyStore _keyStore;

  //sharePref
  @override
  Future<void> saveStringParameter(String key, String value) async {
    final saved = await _sharedPreference.setString(key, value);
    if (!saved) {
      throw StateError('ذخیره در SharedPreferences ناموفق بود.');
    }
  }

  //sharePref
  @override
  Future<String?> getStringParameter(String key) async {
    return _sharedPreference.getString(key);
  }

  //secureStorage
  @override
  Future<void> saveSecureStringParameter(String key, String value) {
    return _secureStorage.write(key: key, value: value);
  }

  //secureStorage
  @override
  Future<String?> getSecureStringParameter(String key) {
    return _secureStorage.read(key: key);
  }

  @override
  Future<void> savePasswordParameter(String value) {
    return _secureStorage.write(
      key: LocalStorageKeys.loginPass,
      value: value,
    );
  }

  @override
  Future<String?> getPasswordParameter() {
    return _secureStorage.read(key: LocalStorageKeys.loginPass);
  }

}
