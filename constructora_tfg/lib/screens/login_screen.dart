// ignore_for_file: unnecessary_null_comparison, dead_null_aware_expression, unnecessary_non_null_assertion

import 'package:constructora_tfg/screens/menu_admin_screen.dart';
import 'package:constructora_tfg/screens/menu_user_screen.dart';
import 'package:constructora_tfg/services/auth_service.dart';
import 'package:flutter/material.dart';

//Pantalla inicial de la aplicación.
//Permite a los usuarios autenticarse mediante credenciales tradicionales
//(correo y contraseña) o a través de Google Sign-In.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscureText = true;

  //Controladores para los campos de texto del formulario.
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  //Servicio de autenticación para la conexión con el servidor.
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
            //Imágen del logo de la app
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset('assets/logo/icono_app.png', width: 100, height: 100,),
            ),
            const SizedBox(height: 24),
            const Text(
              "GESTOBRA PRO",
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.w700,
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

            //Formulario de inició de sesión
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

                  //Campo del correo, usado para iniciar sesion
                  TextField(
                    controller: _emailController,
                    autofillHints: const [AutofillHints.email],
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

                  //Campo de la contraseña, se han ocultado los
                  //carácteres para una mayor seguridad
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
                  
                  //Botón para Iniciar Sesión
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

                  //Botón para iniciar sesión con GOOGLE
                  OutlinedButton.icon(
                    onPressed: () async {
                      
                      //Llamamos al método para pasarle los datos de inicio de sesión
                      final usuario = await _authService.loginConGoogle();

                      //Comprobamos que los datos no estan vacios y pasamos a la sigueinte página
                      if (usuario != null && usuario.id != null) {
                        _navegarSegunRol(
                          usuario.rol ?? 'USER',
                          usuario.email,
                          usuario.id!,
                        );
                      } else {

                        //Si no obtenemos nada, mandamos mensaje de error.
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

  //Método para iniciar sesión, depués de pulsar el botón
  void _handleLogin() async {
    String email = _emailController.text.trim();
    String password = _passController.text.trim();

    //Comporbamos que los datos no estan vacíos
    if (email.isEmpty || password.isEmpty) return;

    try {
      //usamos el método para iniciar sesión
      var user = await _authService.login(email, password);

      if (user != null) {
        //Dependiendo el ROl del usuario, pasamos a una pestaña u a otra
        _navegarSegunRol(user.rol ?? 'USER', email, user.id!);
      }
    } catch (e) {
      //En caso de error, mostramos el error por pantalla
      print("❌ Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error de conexión con la base de datos")),
      );
    }
  }

  //Dependiendo del ROL del usuario, entaremos a una página o a otra
  void _navegarSegunRol(String rol, String email, int id) {
    if (rol.toUpperCase() == 'ADMIN') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => MenuAdminScreen(correo: email, usuarioId: id),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => MenuUserScreen(correo: email, usuarioId: id),
        ),
      );
    }
  }
}
