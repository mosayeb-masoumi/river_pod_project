
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../config/local_storage_key.dart';

abstract interface class TextStorageLocalDatasource {
  Future<void> saveToPreferences(String value);
  Future<String?> readFromPreferences();

  Future<void> saveToSecureStorage(String value);
  Future<String?> readFromSecureStorage();
}

class TextStorageLocalDatasourceImpl implements TextStorageLocalDatasource{

  final FlutterSecureStorage _secureStorage;
  TextStorageLocalDatasourceImpl(this._secureStorage);



  @override
  Future<void> saveToPreferences(String value) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(LocalStorageKey.preferencesKey, value);
    if (!saved) {
      throw StateError('ذخیره‌سازی متن در SharedPreferences ناموفق بود.');
    }
  }

  @override
  Future<String?> readFromPreferences() async{
    final preferences = await SharedPreferences.getInstance();
    return preferences.getString(LocalStorageKey.preferencesKey);
  }

  @override
  Future<void> saveToSecureStorage(String value) {
    return _secureStorage.write(key: LocalStorageKey.secureKey, value: value);
  }

  @override
  Future<String?> readFromSecureStorage() {
    return _secureStorage.read(key: LocalStorageKey.secureKey);
  }

}