import 'dart:convert';
import 'package:crypto/crypto.dart'; 

//Clase utilizada para la seguridad en la app
class SecurityUtils {

  //Métodod para encriptar la contraseña
  static String encriptarPassword(String password) {

    // Convertimos la contraseña a bytes
    var bytes = utf8.encode(password); 

    //Aplicamos el algortimo SHA-256
    var digest = sha256.convert(bytes); 
    
    // Devolvemos el hash en texto
    return digest.toString(); 
  }
}