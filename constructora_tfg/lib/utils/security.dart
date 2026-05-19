import 'dart:convert';
import 'package:crypto/crypto.dart'; 

class SecurityUtils {
  static String encriptarPassword(String password) {
    var bytes = utf8.encode(password); // Convertimos la pass a bytes
    var digest = sha256.convert(bytes); // Aplicamos SHA-256
    return digest.toString(); // Devolvemos el hash en texto
  }
}