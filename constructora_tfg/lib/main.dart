import 'package:constructora_tfg/config/preferences.dart';
import 'package:constructora_tfg/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

//adb reverse tcp:8080 tcp:8080

//Contenedor que guarda el tema, dependiendo de las Preferencias del usuario.
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(
  Preferences.isDarkMode ? ThemeMode.dark : ThemeMode.light,
);

void main() async{

  //Comprueba que el canal de comunicación esta listo.
  WidgetsFlutterBinding.ensureInitialized();
  //Cargamos las SharedPreferences
  await Preferences.init(); 

  //Inicializamos el SDK de Firebase para permitir el Login
  await Firebase.initializeApp(); 

  //Arrancamos la clase principal
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    /** Constructor que escucha el themeNotifier, 
    para cambiar el tema según las preferncias del usuario**/
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, currentMode, __) {
        return MaterialApp(
          title: 'Constructora TFG',

          //Ocultamos la etiqueta de "Debuj"
          debugShowCheckedModeBanner: false,

          // Configuración de temas nativos 
          themeMode: currentMode, //Escoge un tema segun nuestras preferencias

          //Configuración del tema claro
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.deepOrange,
            scaffoldBackgroundColor: Colors.white,
          ),

          //Configuración del tema oscuro
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.orange,
          ),
          
          //Acceso al Splash screen de la app
          home: const SplashScreen(), 
        );
      },
    );
  }
}

