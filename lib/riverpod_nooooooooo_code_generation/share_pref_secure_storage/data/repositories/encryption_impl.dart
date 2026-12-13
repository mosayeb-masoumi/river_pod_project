import 'dart:convert';

import 'package:encrypt/encrypt.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/share_pref_secure_storage/domain/local_storage_keys.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/share_pref_secure_storage/domain/repositories/i_encryption.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EncryptionProviderImpl extends IEncryption {
  @override
  String aesEncryption(String inputKey, String value) {
    final data = _getIVForAesByKey(inputKey);
    final key = data['key'];
    final iv = data['iv'];

    final encryptFunc = Encrypter(AES(key));

    return (encryptFunc.encrypt(value, iv: iv).base64);
  }

  @override
  String aesDecryption(String inputKey, String value) {
    final data = _getIVForAesByKey(inputKey);
    final key = data['key'];

    final iv = data['iv'];

    final encryptFunc = Encrypter(AES(key));

    return (encryptFunc.decrypt64(value, iv: iv));
  }

  Future<String> aesObjectEncryption(
      Map<dynamic, dynamic> applicationInfo) async {
    var userData = json.encode(applicationInfo);

    final data = await _getIVForAes();
    final key = data['key'];
    final iv = data['iv'];

    final encryptFunc = Encrypter(AES(key));

    return (encryptFunc.encrypt(userData, iv: iv).base64);
  }

  Map<String, dynamic> _getIVForAesByKey(String inputKey) {
    final key = Key.fromBase64(inputKey);
    final iv = IV.fromLength(16);
    final pureData = {'key': key, 'iv': iv};
    return pureData;
  }

  Future<Map<String, dynamic>> _getIVForAes() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.clear();
    var reservedData = prefs.getString(LocalStorageKeys.aesKeyWithoutParam);
    if (reservedData != null) {
      return json.decode(reservedData);
    }

    final key = Key.fromLength(32);
    final iv = IV.fromLength(64);

    final pureData = {'key': key, 'iv': iv};
    var data = json.encode(pureData);
    prefs.setString(LocalStorageKeys.aesKeyWithoutParam, data);

    return pureData;
  }

  @override
  Future<String> aesDecryptionAsync(String inputKey, String value) async {
    final data = _getIVForAesByKey(inputKey);
    final key = data['key'];

    final iv = data['iv'];

    final encryptFunc = Encrypter(AES(key));

    return (encryptFunc.decrypt64(value, iv: iv));
  }

  @override
  Future<String> aesEncryptionAsync(String inputKey, String value) async {
    final data = _getIVForAesByKey(inputKey);
    final key = data['key'];
    final iv = data['iv'];

    final encryptFunc = Encrypter(AES(key));

    return (encryptFunc.encrypt(value, iv: iv).base64);
  }
}