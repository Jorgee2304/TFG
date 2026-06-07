import 'package:flutter/material.dart';
import 'login_screen.dart';

//Pantalla de inicio, que actua como puente de carga.
//Su función es ofrecer una transición fluida mientras se validan 
//servicios o se inicializa la conexión con el backend de Spring Boot.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _iniciarTemporizador();
  }

  //Lógica del flujo, implementamos un retraso controlado.
  Future<void> _iniciarTemporizador() async {

    //Retraso para permitir al usuario reconocer la marca
    await Future.delayed(const Duration(seconds: 3));
   
    if (!mounted) return;
    //Usamos 'addPostFrameCallback' para diferir la navegación al final 
    //del ciclo de renderizado, evitando errores de aserción del Navigator.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      //'pushReplacement' elimina el Splash del historial de navegación,
      //evitando que el usuario regrese a la carga al pulsar el botón 'Atrás'.
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const LoginScreen(),
          transitionDuration: const Duration(milliseconds: 800),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            
            //Bloque con el logo y el nombre de la app
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.asset(
                        'assets/logo/icono_app.png',
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  const Text(
                    "GESTOBRA PRO",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 3.0,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  
                  Text(
                    "GESTIÓN DE OBRAS Y PROYECTOS",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            
            //Indicador para el estado de la conexión
            Positioned(
              bottom: 60,
              child: Column(
                children: [
                  SizedBox(
                    width: 35,
                    height: 35,
                    child: CircularProgressIndicator(
                      color: Colors.black,
                      strokeWidth: 3,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Conectando con el servidor...",
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12, letterSpacing: 0.5),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}