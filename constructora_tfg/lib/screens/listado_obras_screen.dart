import 'package:constructora_tfg/models/obra.dart';
import 'package:constructora_tfg/services/obra_service.dart';
import 'package:flutter/material.dart';

class PantallaTodasLasObras extends StatefulWidget {
  final int usuarioId;
  const PantallaTodasLasObras({super.key, required this.usuarioId});

  @override
  State<PantallaTodasLasObras> createState() => _PantallaTodasLasObrasState();
}

class _PantallaTodasLasObrasState extends State<PantallaTodasLasObras> {
  final ObraService _obraService = ObraService();
  late Future<List<Obra>> _obrasFuture;

  @override
  void initState() {
    super.initState();
    _obrasFuture = _obraService
        .listarObras(); // Asegúrate de tener este método en el service
  }

  void _refrescarLista() {
    setState(() {
      _obrasFuture = _obraService.listarObras();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo de Obras"),
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder<List<Obra>>(
        future: _obrasFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return const Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || snapshot.data!.isEmpty)
            return const Center(child: Text("No hay obras en el servidor"));

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final obra = snapshot.data![index];
              return ListTile(
                leading: const Icon(Icons.apartment, color: Colors.blue),
                title: Text(obra.nombre),
                subtitle: Text("${obra.localidad} - ${obra.direccion}"),
                trailing: Row(
                  mainAxisSize:
                      MainAxisSize.min, // ¡VITAL! Evita errores de layout
                  children: [
                    // 🔗 BOTÓN 1: VINCULAR
                    IconButton(
                      icon: const Icon(Icons.link, color: Colors.green),
                      tooltip: 'Vincular a mis proyectos',
                      onPressed: () async {
                        bool ok = await _obraService.vincularObraUsusario(
                          obra.id!,
                          widget.usuarioId,
                        );
                        if (ok) {
                          // Si esto se ejecuta, Java ha devuelto un 200 OK
                          Navigator.pop(context, true);
                        } else {
                          // Si sale esto, el problema está en la URL o el Servidor
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "❌ Fallo en el servidor al vincular",
                              ),
                            ),
                          );
                        }
                      },
                    ),
                    // 🗑️ BOTÓN 2: BORRAR
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      tooltip: 'Eliminar permanentemente',
                      onPressed: () async {
                        bool borrar = await _confirmarAccion(
                          context,
                          "⚠️ ¿Eliminar?",
                          "Vas a borrar '${obra.nombre}'. Esta acción no se puede deshacer.",
                        );
                        if (borrar == true) {
                          bool exito = await _obraService.eliminarObra(
                            obra.id!,
                          );
                          if (exito) {
                            _refrescarLista(); // Refrescamos esta lista azul
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "🗑️ Obra eliminada de la base de datos",
                                ),
                              ),
                            );
                          } else {
                            // Mostrar error si no se pudo borrar
                            _mostrarErrorBorrado(context);
                          }
                        }
                      },
                    ),
                  ],
                ),
                // onTap ahora queda nulo, las acciones están en los botones
                onTap: null,
              );
            },
          );
        },
      ),
    );
  }

  Future<bool> _confirmarAccion(
    BuildContext context,
    String titulo,
    String mensaje,
  ) async {
    return await showDialog(
          context: context,
          builder: (c) => AlertDialog(
            title: Text(titulo),
            content: Text(mensaje),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(c, false),
                child: const Text("CANCELAR"),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(c, true),
                child: const Text("ACEPTAR"),
              ),
            ],
          ),
        ) ??
        false;
  }

  void _mostrarErrorBorrado(BuildContext context) {
    showDialog(
      context: context,
      builder: (c) => const AlertDialog(
        title: Text("❌ No se puede borrar"),
        content: Text(
          "Esta obra tiene datos asociados (como usuarios o partes). Debes borrar esas relaciones primero o configurar el borrado en cascada en la base de datos.",
        ),
      ),
    );
  }
}
