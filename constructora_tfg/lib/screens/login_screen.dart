import 'package:constructora_tfg/screens/menu_admin_screen.dart';
import 'package:constructora_tfg/screens/menu_user_screen.dart';
import 'package:constructora_tfg/services/auth_service.dart';
import 'package:flutter/material.dart';

/// [LoginScreen] es la pantalla inicial de la aplicación.
/// Permite a los usuarios autenticarse mediante credenciales tradicionales
/// (correo y contraseña) o a través de Google Sign-In.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscureText = true;

  // Controladores para los campos de texto del formulario.
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  // Servicio de autenticación para la conexión con el backend (Spring Boot/Java).
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FF),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 80),
            // Sección del logotipo de la aplicación.
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.build, color: Colors.white, size: 40),
            ),
            const SizedBox(height: 24),
            const Text(
              "Gestobra PRO",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: -1,
              ),
            ),
            const Text(
              "GESTIÓN DE OBRAS Y PROYECTOS",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 40),

            // Contenedor principal del formulario de inicio de sesión.
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Correo",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _emailController,
                    autofillHints: const [AutofillHints.email],
                    // Se omite autofillHints temporalmente para evitar problemas de rendimiento detectados en ciertos dispositivos.
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Contraseña",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _passController,
                    obscureText: _obscureText,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () =>
                            setState(() => _obscureText = !_obscureText),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _handleLogin,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text("Iniciar Sesión"),
                  ),
                  const SizedBox(height: 24),
                  const Row(
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "O ENTRAR CON",
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Botón Google
                  OutlinedButton.icon(
                    onPressed: () async {
                      print("1. Iniciando Google con el backend de Java...");

                      // 🚩 ESTA ES LA CLAVE: Llamamos a tu servicio, no a Firebase directamente
                      final usuario = await _authService.loginConGoogle();

                      // Busca esto en tu login_screen.dart (el botón de Google)
                      if (usuario != null && usuario.id != null) {
                        _navegarSegunRol(
                          usuario.rol ?? 'USER',
                          usuario.email,
                          usuario.id!, // ✅ ESTO ES UN INT. Esto quita el error de la imagen 4a9130.
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Error: El servidor no devolvió un ID válido",
                            ),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.account_circle, color: Colors.red),
                    label: const Text(
                      "Entrar con Google",
                      style: TextStyle(color: Colors.black),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Maneja el proceso de inicio de sesión mediante credenciales (correo y contraseña).
  ///
  /// Realiza la validación de los campos y se comunica con el backend a través de [AuthService].
  void _handleLogin() async {
    String email = _emailController.text.trim();
    String password = _passController.text.trim();

    if (email.isEmpty || password.isEmpty) return;

    try {
      print("📡 Conectando con el servidor Java...");
      var user = await _authService.login(email, password);

      if (user != null) {
        // Se asigna el rol del usuario obtenido de la respuesta, asignando 'USER' por defecto si es nulo.
        _navegarSegunRol(user.rol ?? 'USER', email, user.id!);
      }
    } catch (e) {
      print("❌ Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error de conexión con la base de datos")),
      );
    }
  }

  /// Redirige al usuario a la pantalla correspondiente en función de su rol.
  ///
  /// [rol] indica el nivel de acceso del usuario (por ejemplo, 'ADMIN' o 'USER').
  void _navegarSegunRol(String rol, String email, int id) {
    if (rol.toUpperCase() == 'ADMIN') {
      print("👑 Acceso concedido: ADMINISTRADOR");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => MenuAdminScreen(correo: email, usuarioId: id),
        ),
      );
    } else {
      print("👷 Acceso concedido: CLIENTE");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => MenuUserScreen(correo: email, usuarioId: id),
        ),
      );
    }
  }
}
