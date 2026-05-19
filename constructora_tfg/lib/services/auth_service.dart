import 'package:constructora_tfg/models/usuario.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // 1. La URL base sin barra al final
  static const String serverUrl = "http://localhost:8080/api/auth";
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: serverUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 13),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  Future<Usuario?> loginConGoogle() async {
    try {
      // Abrimos el selector de cuentas de Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser != null) {
        print("📡 Enviando datos de Google: ${googleUser.email}");

        final response = await _dio.post(
          "/google", // Se pega a .../api/auth/google
          data: {
            "email": googleUser.email,
            "nombre": googleUser.displayName ?? "Usuario Nuevo",
          },
        );

        if (response.statusCode == 200) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setInt('usuario_id', response.data['id']);
          await prefs.setString('usuario_rol', response.data['rol']);
          return Usuario.fromJson(response.data);
        }
      }
    } catch (e) {
      print("❌ Error en Login Google: $e");
    }
    return null;
  }

  Future<Usuario?> login(String email, String password) async {
    try {
      // OJO: Aquí ponemos "login" SIN la barra delante
      // Esto hace que se pegue a la baseUrl correctamente: .../api/auth/login
      print("📡 Enviando POST a: $serverUrl/login");

      final response = await _dio.post(
        "/login",
        data: {"email": email, "password": password},
      );

      if (response.statusCode == 200) {
        print("✅ ¡Conectado! Datos recibidos: ${response.data}");
        return Usuario.fromJson(response.data);
      }
    } on DioException catch (e) {
      print("❌ ERROR DE RED:");
      print("Tipo: ${e.type}");
      print(
        "Ruta intentada: ${e.requestOptions.uri}",
      ); // Esto nos dirá si la URL se ha montado bien
      if (e.response != null) {
        print("Código del servidor: ${e.response?.statusCode}");
        print("Mensaje del servidor: ${e.response?.data}");
      } else {
        print("El servidor no llegó a responder (Timeout).");
      }
    } catch (e) {
      print("❌ Error inesperado: $e");
    }
    return null;
  }
}
