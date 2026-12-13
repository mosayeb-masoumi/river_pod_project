import '../local_storage_keys.dart';
import '../repositories/i_storage.dart';

class SaveToPreferencesUsecase {
  const SaveToPreferencesUsecase(this._storage);
  final IStorage _storage;

  Future<void> call(String value) {
    return _storage.saveStringParameter(LocalStorageKeys.sharedText, value);
  }
}

class ReadFromPreferencesUsecase {
  const ReadFromPreferencesUsecase(this._storage);
  final IStorage _storage;

  Future<String?> call() {
    return _storage.getStringParameter(LocalStorageKeys.sharedText);
  }
}

class SaveToSecureStorageUsecase {
  const SaveToSecureStorageUsecase(this._storage);
  final IStorage _storage;

  Future<void> call(String value) {
    return _storage.saveSecureStringParameter(LocalStorageKeys.secureText, value);
  }
}

class ReadFromSecureStorageUsecase {
  const ReadFromSecureStorageUsecase(this._storage);
  final IStorage _storage;

  Future<String?> call() {
    return _storage.getSecureStringParameter(LocalStorageKeys.secureText);
  }
}

class SavePassUsecase {
  const SavePassUsecase(this._storage);

  final IStorage _storage;

  Future<void> call(String password) {
    return _storage.savePasswordParameter(password);
  }
}

class ReadPassUsecase {
  const ReadPassUsecase(this._storage);

  final IStorage _storage;

  Future<String?> call() {
    return _storage.getPasswordParameter();
  }
}
