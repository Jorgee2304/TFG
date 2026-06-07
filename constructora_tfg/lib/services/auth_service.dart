import 'package:constructora_tfg/models/usuario.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:constructora_tfg/config/constants.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

//Clase de servicio que implementa la utenticacion de usuarios
class AuthService {

  //Inicializamos el login con google
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);

  //Inicializamos el cliente de RED
  final Dio _dio = Dio(
    BaseOptions(

      //Usamos la URL raiz del servidor
      baseUrl: Constants.apiBaseUrl,

      //Tiempo maximo para establecer conexión
      connectTimeout: const Duration(seconds: 15),

      //Tiempo máximo para recibir la respuesta
      receiveTimeout: const Duration(seconds: 13),
    ),
  );

  //Método POST: Autenticación delegada OAuth
  Future<Usuario?> loginConGoogle() async {
    try {
      //Abrimos el selector de cuentas de Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      //Comprobamos que el Usuario no sea nulo
      if (googleUser != null) {
        //Enviamos el endpoint a Firebase, añadiendo el email y nombre del usuario
        final response = await _dio.post("/auth/google",data: {"email": googleUser.email,
        "nombre": googleUser.displayName ?? "Usuario Nuevo"});

        //Verificación de la respuesta
        if (response.statusCode == 200) {
          //Cargamos las preferencias y datos del usuario(modo oscuro, permisos, id, rol...)
          final prefs = await SharedPreferences.getInstance();
          await prefs.setInt('usuario_id', response.data['id']);
          await prefs.setString('usuario_rol', response.data['rol']);

          //Guardamos los datos del usuario
          await _guardarSesion(response.data);
          //Mapeamos los datos del en el modelo Usuario
          return Usuario.fromJson(response.data);
        }
      }
    } catch (e) {
      //En caso de error, capturamos los fallos
      print("Error en el Login de GOOGLE: $e");
    }
    //En caso de error devolvemos un valor null
    return null;
  }

  //Método POST: Validación de  credenciales 
  Future<Usuario?> login(String email, String password) async {
    try {
      //Enviamos el endpoint al servidor, inyectando el email y la contraseña.
      final response = await _dio.post("/auth/login",data: {"email": email, "password": password});

      //Verificación de la respuesta
      if (response.statusCode == 200) {

        //Guardamos los datos del usuario
        await _guardarSesion(response.data);
        //Mapeamos la respuesta en el modelo Usuario
        return Usuario.fromJson(response.data);
      }
    } on DioException catch (e) {
      //En caso de error, capturamos los fallos
      print("Error iniciando sesion: $e");
    }
    //En caso de error devolvemos un null
    return null;
  }

  //Centraliza el guardado de datos del usuario tras un login exitoso
  Future<void> _guardarSesion(Map<String, dynamic> data) async {
    
    //Inicializamos las preferencias y guardamos los datos
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('usuario_id', data['id']);
    await prefs.setString('usuario_rol', data['rol']);
  }
}
