import 'package:shared_preferences/shared_preferences.dart';

class Preferences {
  static late SharedPreferences _preferencias;

  //Creamos las propiedades globales que luego usaremos
  static String _nombre = ""; //Nombre que usaremos
  static bool _isDarkMode = false; //Variable para cambiar el aspecto
  static bool _ubicacionUser = false; //Variable para pedir la ubicacion
  static bool _camaraPermiso = false; //Variable para pedir permiso a la camara

  static Future init() async {
    _preferencias = await SharedPreferences.getInstance();
  }

  //Creamos los metodos para devolver los valores
  static get nombre {
    return _preferencias.getString('nombre') ?? _nombre;
  }

  static set nombre(String nombre) {
    _nombre = nombre;
    _preferencias.setString('nombre', nombre);
  }

  static get isDarkMode {
    return _preferencias.getBool('modo_oscuro') ?? _isDarkMode;
  }

  static set isDarkMode(bool darkMode) {
    _isDarkMode = darkMode;
    _preferencias.setBool('modo_oscuro', darkMode);
  }

  static get camara {
    return _preferencias.getBool('camara') ?? _camaraPermiso;
  }

  static set camara(bool camara) {
    _camaraPermiso = camara;
    _preferencias.setBool('camara', camara);
  }

  static get ubicacion {
    return _preferencias.getBool('ubicacion') ?? _ubicacionUser;
  }

  static set ubicacion(bool ubicacion) {
    _ubicacionUser = ubicacion;
    _preferencias.setBool('ubicacion', ubicacion);
  }


}
