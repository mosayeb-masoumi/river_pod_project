abstract interface class IStorage {
  Future<void> saveStringParameter(String key, String value);
  Future<String?> getStringParameter(String key);

  Future<void> saveSecureStringParameter(String key, String value);
  Future<String?> getSecureStringParameter(String key);

  Future<void> savePasswordParameter(String value);
  Future<String?> getPasswordParameter();
}
