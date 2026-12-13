abstract class IEncryption {

  String aesEncryption(String inputKey, String value);
  String aesDecryption(String inputKey, String value);

  Future<String> aesEncryptionAsync(String inputKey, String value);
  Future<String> aesDecryptionAsync(String inputKey, String value);

}