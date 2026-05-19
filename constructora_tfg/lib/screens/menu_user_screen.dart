import 'package:constructora_tfg/models/obra.dart';
import 'package:constructora_tfg/screens.dart';
import 'package:constructora_tfg/screens/login_screen.dart';
import 'package:flutter/material.dart';
import '../services/obra_service.dart';

class MenuUserScreen extends StatefulWidget{
  final String correo;
  final int usuarioId;
  
  const MenuUserScreen({super.key, required this.correo, required this.usuarioId});


  @override
  State<MenuUserScreen> createState() => _MenuPrincipaslState();
}
  
class _MenuPrincipaslState extends State<MenuUserScreen> {
  final ObraService _obraService = ObraService();
  late Future<List<Obra>> _obrasFuture;

//Cargamos la lista de las obras al iniciar sesion
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text("Panel User")],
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
                    return ListTile(
                      leading: const Icon(
                        Icons.construction,
                        color: Colors.deepOrange,
                      ),
                      title: Text(obra.nombre),
                      subtitle: Text(obra.direccion),
                    );
                  },
                );
              },
            ),
          ),
          // 3. PARTE INFERIOR: Botones de user
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _botonAccion(Icons.link, "Vincular mi Obra", Colors.orange, () {
                  print("Abrir diálogo para meter código de obra");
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
}
