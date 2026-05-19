import 'package:constructora_tfg/models/obra.dart';
import 'package:constructora_tfg/screens.dart';
import 'package:constructora_tfg/screens/admin_screen.dart';
import 'package:constructora_tfg/screens/formulario_crear_obra.dart';
import 'package:constructora_tfg/screens/listado_obras_screen.dart';
import 'package:constructora_tfg/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../services/obra_service.dart';

class MenuAdminScreen extends StatefulWidget {
  final String correo;
  final int usuarioId;

  const MenuAdminScreen({
    super.key,
    required this.correo,
    required this.usuarioId,
  });

  @override
  State<MenuAdminScreen> createState() => _MenuPrincipaslState();
}

class _MenuPrincipaslState extends State<MenuAdminScreen> {
  final ObraService _obraService = ObraService();
  late Future<List<Obra>> _obrasFuture;

  //Cargamos la lista de las obras al iniciar sesion
  @override
  void initState() {
    super.initState();
    _obrasFuture = _obraService.listarObrasPorCliente(widget.usuarioId);
  }

  Future<void> _cerrarSesion() async {
    try {
      // Cerramos sesión en Firebase y Google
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text("Panel ADMIN")],
        ),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // 1. Cabecera con nombre de usuario
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            color: Colors.orange.shade50,
            child: Text(
              "Bienvenido, ${widget.correo}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Mis Proyectos Activos",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          // 2. Lista de proyectos (Lo que ya tenías)
          Expanded(
            child: FutureBuilder<List<Obra>>(
              future: _obrasFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting)
                  return const Center(child: CircularProgressIndicator());
                if (!snapshot.hasData || snapshot.data!.isEmpty)
                  return const Center(child: Text("No tienes obras asignadas"));

                return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final obra = snapshot.data![index];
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
                        // 🚪 ENTRAR AL DETALLE
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AdminScreen(
                                obraSeleccionada: obra,
                              ), // Tu detalle con pestañas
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
          // 3. PARTE INFERIOR: Botones de Admin
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _botonAccion(
                  Icons.add_circle,
                  "Añadir Obra",
                  Colors.green,
                  () async {
                    final exito = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            FormularioCrearObra(usuarioId: widget.usuarioId),
                      ),
                    );

                    // 2. Si el formulario nos devolvió 'true' (porque guardó bien), refrescamos
                    if (exito == true) {
                      setState(() {
                        // Volvemos a pedir las obras al servidor de Teruel
                        _obrasFuture = _obraService.listarObrasPorCliente(
                          widget.usuarioId,
                        );
                      });
                    }
                  },
                ),
                _botonAccion(Icons.visibility, "Ver Todas", Colors.blue, () async {
                  final seHaVinculado = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          PantallaTodasLasObras(usuarioId: widget.usuarioId),
                    ),
                  );

                  // 2. Si al volver, la otra pantalla nos dice 'true', refrescamos
                  if (seHaVinculado == true) {
                    setState(() {
                      // Esta línea vuelve a llamar a tu servidor de Java en IntelliJ
                      _obrasFuture = _obraService.listarObrasPorCliente(
                        widget.usuarioId,
                      );
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("✅ Proyecto añadido a tu lista"),
                      ),
                    );
                  }
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _botonAccion(
    IconData icono,
    String texto,
    Color color,
    VoidCallback accion,
  ) {
    return ElevatedButton.icon(
      onPressed: accion,
      icon: Icon(icono, color: Colors.white),
      label: Text(texto),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
    );
  }

  // --- FUNCIONES DE APOYO ---

  // 1. Esta función refresca el Future para que Flutter vuelva a pedir los datos a Teruel
  void _refrescarLista() {
    setState(() {
      _obrasFuture = _obraService.listarObrasPorCliente(widget.usuarioId);
    });
  }
}
