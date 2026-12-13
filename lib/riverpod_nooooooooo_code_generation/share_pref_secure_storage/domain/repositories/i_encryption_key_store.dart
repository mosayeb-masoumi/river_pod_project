abstract interface class IEncryptionKeyStore {
  Future<String> getOrCreateKey();
}