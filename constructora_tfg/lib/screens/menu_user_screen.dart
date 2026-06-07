import 'package:constructora_tfg/config/preferences.dart';
import 'package:constructora_tfg/main.dart';
import 'package:constructora_tfg/models/obra.dart';
import 'package:constructora_tfg/screens/detalle_obra_screen.dart';
import 'package:constructora_tfg/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/obra_service.dart';

//Clase dedicada al menu principal del USER, que 
//solo puede ver sus obras activas, y mirar su información
class MenuUserScreen extends StatefulWidget {
  final String correo;
  final int usuarioId;

  const MenuUserScreen({
    super.key,
    required this.correo,
    required this.usuarioId,
  });

  @override
  State<MenuUserScreen> createState() => _MenuPrincipaslState();
}

class _MenuPrincipaslState extends State<MenuUserScreen> {
  final ObraService _obraService = ObraService();
  late Future<List<Obra>> _obrasFuture;

  //Cargamos la lista de las obras al iniciar sesion
  @override
  void initState() {
    super.initState();
    _obrasFuture = _obraService.listarObrasPorCliente(widget.usuarioId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text("Panel USER")],
        ),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        actions: [
          //Botón para cerrar sesion
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _cerrarSesion()
          ),
        ],
      ),
      body: Column(
        children: [
          //Cabecera con nombre de usuario
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            color: Colors.orange.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "Bienvenido, ${widget.correo}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                //Botón para ajustar las preferencias
                IconButton(
                  icon: const Icon(
                    Icons.settings,
                    color: Colors.deepOrange,
                    size: 26,
                  ),
                  tooltip: "Ajustes de la aplicación",
                  onPressed: () =>
                      _mostrarPanelAjustes(context),
                ),
              ],
            ),
          ),
          //Muestra todas las obras del usuario en cuestión
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Mis Proyectos Activos",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          //Mostramos todas las obras
          Expanded(
            child: FutureBuilder<List<Obra>>(
              future: _obrasFuture,
              //Comprobamos que el eusuario tenga obras activas
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting)
                  return const Center(child: CircularProgressIndicator());
                if (!snapshot.hasData || snapshot.data!.isEmpty)
                  return const Center(child: Text("No tienes obras asignadas"));
                return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final obra = snapshot.data![index];
                    //Creamos una carta para cada Obra que tenga el cliente, 
                    //mostrando nombre y ubicación.
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      elevation: 3,
                      child: ListTile(
                        leading: const Icon(
                          Icons.construction,
                          color: Colors.deepOrange,
                        ),
                        title: Text(
                          obra.nombre,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(obra.direccion),
                        //Al pulsar sobre dicha obra, entramos en su página de resumen
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetalleObraScreen(
                                obra: obra,
                                esAdmin: false,
                              )
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  //Mostramos el panel de las Preferencias
  void _mostrarPanelAjustes(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        //Usamos StatefulBuilder para que los switches se muevan en tiempo real
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 50,
                      height: 5,
                      decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Ajustes de la Aplicación",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepOrange),
                  ),
                  const SizedBox(height: 15),
                  
                  //Elección modo oscuro
                  SwitchListTile(
                    title: const Text("Modo Oscuro Visual", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                    subtitle: const Text("Cambia la interfaz de la constructora"),
                    secondary: const Icon(Icons.brightness_2, color: Colors.indigo),
                    value: Preferences.isDarkMode,
                    activeColor: Colors.deepOrange,
                    onChanged: (bool value) {
                      setState(() { //Actualiza la pantalla principal
                        Preferences.isDarkMode = value;
                        themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
                      });
                      setModalState(() {}); //Actualiza el switch dentro del modal
                    },
                  ),
                  const Divider(),

                  //Activar Ubicacion de la App
                  SwitchListTile(
                    title: const Text("Permiso de Ubicación GPS", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                    subtitle: const Text("Rastrea coordenadas de las obras"),
                    secondary: const Icon(Icons.location_on, color: Colors.redAccent),
                    value: Preferences.ubicacionUser,
                    activeColor: Colors.deepOrange,
                    onChanged: (bool value) async {
                      if (value) {
                        PermissionStatus status = await Permission.location.request();
                        if (status.isGranted) {
                          setModalState(() { Preferences.ubicacionUser = true; });
                        } else {
                          _msgPermiso("Ubicación");
                          setModalState(() { Preferences.ubicacionUser = false; });
                        }
                      } else {
                        setModalState(() { Preferences.ubicacionUser = false; });
                      }
                      setState(() {});
                    },
                  ),
                  const Divider(),

                  //Activar Permisos de la cámara
                  SwitchListTile(
                    title: const Text("Permiso de Cámara", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                    subtitle: const Text("Permite adjuntar fotos a los partes"),
                    secondary: const Icon(Icons.camera_alt, color: Colors.teal),
                    value: Preferences.camaraPermiso,
                    activeColor: Colors.deepOrange,
                    onChanged: (bool value) async {
                      if (value) {
                        PermissionStatus status = await Permission.camera.request();
                        if (status.isGranted) {
                          setModalState(() { Preferences.camaraPermiso = true; });
                        } else {
                          _msgPermiso("Cámara");
                          setModalState(() { Preferences.camaraPermiso = false; });
                        }
                      } else {
                        setModalState(() { Preferences.camaraPermiso = false; });
                      }
                      setState(() {});
                    },
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            );
          },
        );
      },
    );
  }

  //Método para cerrar sesión
  Future<void> _cerrarSesion() async {
    try {
      //Cerramos sesión en Firebase y Google
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();
    } catch (e) {
      print("Error al cerrar sesión: $e");
    }

    // Regresamos a la pantalla de login borrando el historial de navegación
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  //Método que muestra el mensaje de activación de permisos.
  void _msgPermiso(String permiso) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Activa el permiso de $permiso desde los ajustes de tu Oppo."),
        backgroundColor: Colors.amber[900],
      ),
    );
  }
}
