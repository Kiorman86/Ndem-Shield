import 'package:encrypt/encrypt.dart' as enc;
import 'package:pointycastle/export.dart';

class EncryptionService {
  // Clé publique du serveur (à remplacer par la vraie)
  static final String _serverPublicKeyPem = '''-----BEGIN PUBLIC KEY-----
MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAu1SU1L...
-----END PUBLIC KEY-----''';

  static String encryptWithServerPublicKey(String plainText) {
    final parser = enc.RSAKeyParser();
    final publicKey = parser.parse(_serverPublicKeyPem) as RSAPublicKey;
    final encrypter = enc.Encrypter(enc.RSA(publicKey: publicKey));
    final encrypted = encrypter.encrypt(plainText);
    return encrypted.base64;
  }
}