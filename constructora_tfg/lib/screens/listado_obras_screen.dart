// ignore_for_file: unnecessary_non_null_assertion

import 'package:constructora_tfg/models/obra.dart';
import 'package:constructora_tfg/services/obra_service.dart';
import 'package:flutter/material.dart';

//Calse que muestra todas las obras de la BD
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
    //Cargamos todas las obras del servidor nada más abrir la página
    _obrasFuture = _obraService.listarObras(); 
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
        //Mostramos todas las obras
        title: const Text("Catálogo de Obras"),
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder<List<Obra>>(
        future: _obrasFuture,
        builder: (context, snapshot) {
          //Comporbamos que haya obras, si no mostramos por panatalla el error
          if (snapshot.connectionState == ConnectionState.waiting)
            return const Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || snapshot.data!.isEmpty)
            return const Center(child: Text("No hay obras en el servidor"));

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final obra = snapshot.data![index];
              //Por cada obra, creamos una tarjeta con sus datos
              return ListTile(
                leading: const Icon(Icons.apartment, color: Colors.blue),
                title: Text(obra.nombre),
                subtitle: Text("${obra.localidad} - ${obra.direccion}"),
                trailing: Row(
                  mainAxisSize:
                      MainAxisSize.min, 
                  children: [
                    //Botón para añadir una obra
                    //Esto hace que cambie su clienteID, para poder modificarla
                    IconButton(
                      icon: const Icon(Icons.link, color: Colors.green),
                      tooltip: 'Vincular a mis proyectos',
                      onPressed: () async {
                        bool ok = await _obraService.vincularObraUsusario(
                          obra.id!,
                          widget.usuarioId,
                        );
                        if (ok) {
                          //Si sale bien, sale un 200
                          Navigator.pop(context, true);
                        } else {
                          //En caso de error, mostramos el error
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Fallo en el servidor al vincular",
                              ),
                            ),
                          );
                        }
                      },
                    ),
                    //Botón para eliminar una obra
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      tooltip: 'Eliminar permanentemente',
                      onPressed: () async {
                        bool borrar = await _confirmarAccion(
                          context,
                          "¿Eliminar?",
                          "Vas a borrar '${obra.nombre}'. Esta acción no se puede deshacer.",
                        );
                        //En caso de aceptar, la obra se elimina de la base de datos
                        if (borrar == true) {
                          bool exito = await _obraService.eliminarObra(
                            obra.id!,
                          );
                          if (exito) {
                            // Refrescamos esta lista de todas las obras
                            _refrescarLista(); 
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Obra eliminada de la base de datos",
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

  //Método para confirmar las acciones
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

  //Método para mostrar un mensaje de error
  void _mostrarErrorBorrado(BuildContext context) {
    showDialog(
      context: context,
      builder: (c) => const AlertDialog(
        title: Text("No se puede borrar"),
        
        content: Text(
          "Esta obra tiene datos asociados (como usuarios o partes). Debes borrar esas relaciones primero o configurar el borrado en cascada en la base de datos.",
        ),
      ),
    );
  }
}
