import 'package:constructora_tfg/config/preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'screens.dart'; 

//adb reverse tcp:8080 tcp:8080
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Preferences.init(); //Cargamos las preferencias
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override                                   
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Constructora TFG',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      theme: ThemeData(), //Usamos el tema que hemos creado
      home: const LoginScreen(), // Ponemos el Login como pantalla inicial
    );
  }
}

