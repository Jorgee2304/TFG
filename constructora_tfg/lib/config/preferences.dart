import 'package:shared_preferences/shared_preferences.dart';

class Preferences {
  static late SharedPreferences _preferences; 

  //Método obligatorio para inicializar el disco local en el main.dart
  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  //Nombre
  static String get nombre => _preferences.getString('nombre') ?? "";
  static set nombre(String value) => _preferences.setString('nombre', value);

  //Modo Oscuro
  static bool get isDarkMode => _preferences.getBool('isDarkMode') ?? false;
  static set isDarkMode(bool value) => _preferences.setBool('isDarkMode', value);

  //Ubicación
  static bool get ubicacionUser => _preferences.getBool('ubicacionUser') ?? false;
  static set ubicacionUser(bool value) => _preferences.setBool('ubicacionUser', value);

  //Cámara
  static bool get camaraPermiso => _preferences.getBool('camaraPermiso') ?? false;
  static set camaraPermiso(bool value) => _preferences.setBool('camaraPermiso', value);
}