// ignore_for_file: unnecessary_non_null_assertion, use_build_context_synchronously

import 'package:constructora_tfg/models/fase.dart';
import 'package:constructora_tfg/services/incidencia_service.dart';
import 'package:flutter/material.dart';
import '../../models/obra.dart';
import '../../models/incidencia.dart';
import '../../services/fase_service.dart';

//Página destinada a la gestion de fases
//e incidencias de la obra
class PageGestion extends StatefulWidget {
  final Obra obra;
  final bool esAdmin;
  const PageGestion({super.key, required this.obra, required this.esAdmin});

  @override
  State<PageGestion> createState() => _PageGestionState();
}

class _PageGestionState extends State<PageGestion> {
  final IncidenciaService _incidenciaService = IncidenciaService();
  final FaseService _faseService = FaseService();
  late Future<List<Incidencia>> _incidenciasFuture;
  late Future<List<Fase>> _fasesFuture;

  @override
  void initState() {
    super.initState();
    _refrescarIncidencias();
    _refrescarFases();
  }

  //Cargamos las fases de esta obra al iniciar
  void _refrescarFases() {
    setState(() {
      _fasesFuture = _faseService.listarFases(widget.obra.id!);
    });
  }

  //Cargamos las incidencias de esta obra al iniciar
  void _refrescarIncidencias() {
    setState(() {
      _incidenciasFuture = _incidenciaService.listarIncidenciasPendientes(
        widget.obra.id!,
      );  
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),   
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,   
        children: [
          //Gestión de incidencias
          _buildTituloPage("Gestión de Incidencias"),  
          //Creamos una carta para reportar nuevas incidencias 
          Card(
            elevation: 3,   
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),   
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.redAccent,   
                child: Icon(Icons.add_alert, color: Colors.white),   
              ),
              title: const Text(
                "Reportar nueva incidencia",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),   
              subtitle: const Text(
                "Notifica averías o falta de material",
              ),   
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
              ),   
              //Al pulsar, abrimos un dialogo para añadir datos
              onTap: _mostrarDialogoIncidencia,   
            ),
          ),
          const SizedBox(height: 15),   
          //Creamos otra carta para visualizar las incidencias ya resueltas
          Card(
            elevation: 3,   
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),   
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.green,   
                child: Icon(
                  Icons.assignment_turned_in,
                  color: Colors.white,
                ),   
              ),
              title: const Text(
                "Historial de Incidencias Resueltas",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),   
              subtitle: const Text(
                "Consulta los problemas ya solucionados",
              ),   
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
              ),   
              //Al pulsar, abrimos una lista con las incidencias resueltas
              onTap: _mostrarHistoricoResueltas,   
            ),
          ),
          const SizedBox(height: 15),   
          //Aqui se mostraran las incidencias activas
          const Text(
            "Incidencias activas (Pulsa para resolver):",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),   
          const SizedBox(height: 8),   

          //Creamos una lista con estas incidencias
          FutureBuilder<List<Incidencia>>(
            future: _incidenciasFuture,   
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(),
                  ),
                );   
              }
              //En caso de que la lista este vacía mostramos un texto
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),   
                    title: Text(
                      "Sin incidencias pendientes",
                      style: TextStyle(color: Colors.grey),
                    ),   
                  ),
                );
              }
              //Creamos una carta por cada incidencia
              final lista = snapshot.data!;   
              return Column(
                children: lista
                    .map((inc) => _buildIncidenciaCard(inc))
                    .toList(),
              );   
            },
          ),

          const SizedBox(height: 25),   
          
          //Mostramos las fases de la obra
          _buildTituloPage("Ajustes de Progreso Técnico"),   
          const Text(
            "Marca las fases completadas en orden técnico para avanzar en la obra.",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),   
          const SizedBox(height: 15),   

          //Cargamos las fases
          FutureBuilder<List<Fase>>(
            future: _fasesFuture,   
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                  child: CircularProgressIndicator(),
                );   
              }
              if (snapshot.hasError) {
                return const Text(
                  "Error al cargar las fases de control técnico.",
                );   
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Text(
                  "No hay fases dadas de alta para esta obra.",
                );   
              }

              //Listamos las fases
              final listaFases = snapshot.data!;   
              return Column(
                children: listaFases.asMap().entries.map((entry) {
                  int index = entry.key;   
                  Fase fase = entry.value;   
                  return _buildFaseItem(fase, index, listaFases);   
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  //Método para centralizar el texto
  Widget _buildTituloPage(String titulo) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),   
      child: Text(
        titulo,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),   
    );
  }

  //Método para crear las incidencias pendientes
  Widget _buildIncidenciaCard(Incidencia inc) {
    bool esPendiente = inc.estado == "PENDIENTE";   
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),   
      color: esPendiente ? Colors.red[50] : Colors.green[50],   
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),   
      child: ListTile(
        title: Text(
          inc.titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),   
        subtitle: Text(inc.descripcion),   
        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),   
          decoration: BoxDecoration(
            color: esPendiente ? Colors.red : Colors.green,
            borderRadius: BorderRadius.circular(20),
          ),   
          child: Text(
            inc.estado,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),   
        ),
        //Al pulsar, accedemos a un dialogo para confirmar su ejecucion
        onTap: esPendiente
            ? () => _mostrarDialogoResolver(inc)
            : null,   
      ),
    );
  }

  //Método para crear las fases de la obra
  Widget _buildFaseItem(Fase fase, int index, List<Fase> todasLasFases) {
    bool estaMarcado =
        fase.porcentaje == 100 || fase.estado == 'COMPLETADA';   
    bool habilitado = true;   

    //Esto que tenemos aqui, sirve para que la jerarquía
    //no se pueda alterar
    if (index > 0) {
      Fase anterior = todasLasFases[index - 1];   
      bool anteriorTerminada =
          anterior.porcentaje == 100 ||
          anterior.estado == 'COMPLETADA';   
      if (!anteriorTerminada) {
        habilitado = false;   
      }
    }

    if (index < todasLasFases.length - 1) {
      Fase siguiente = todasLasFases[index + 1];   
      bool siguienteTerminada =
          siguiente.porcentaje == 100 ||
          siguiente.estado == 'COMPLETADA';   
      if (siguienteTerminada) {
        habilitado = false;   
      }
    }

    //Creamos la carta de cada fase
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),   
      color: habilitado ? Colors.white : Colors.grey[100],   
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),   
      child: CheckboxListTile(
        enabled: habilitado,   
        title: Text(
          fase.nombre,   
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: habilitado ? Colors.black : Colors.grey,
          ),   
        ),
        subtitle: Text(
          habilitado
              ? "Cada fase completada aporta un 25% al progreso global"
              : "Bloqueado por orden secuencial de obra",   
          style: TextStyle(
            fontSize: 11,
            color: habilitado ? Colors.grey : Colors.orange[800],
          ),   
        ),
        value: estaMarcado,   
        activeColor: Colors.deepOrange,   
        onChanged: habilitado
            ? (bool? value) async {
                  
                if (value != null) {
                  int nuevoPorcentaje = value ? 100 : 0;   
                  String nuevoEstado = value
                      ? 'COMPLETADA'
                      : 'PENDIENTE';   

                  bool ok = await _faseService.actualizarFase(
                    fase.id!,
                    nuevoPorcentaje,
                  );   

                  if (ok) {
                    setState(() {
                      fase.porcentaje = nuevoPorcentaje;   
                      fase.estado = nuevoEstado;   
                    });
                    _refrescarFases();   
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Error de sincronización con el servidor",
                        ),
                        backgroundColor: Colors.red,
                      ),   
                    );
                  }
                }
              }
            : null,   
      ),
    );
  }

  //Método para crear una nueva incidencia
  void _mostrarDialogoIncidencia() {
    final TextEditingController tituloController =
        TextEditingController();   
    final TextEditingController descController =
        TextEditingController();   

    showDialog(
      context: context,   
      builder: (context) => AlertDialog(
        title: const Text("Reportar Problema"),   
        content: Column(
          mainAxisSize: MainAxisSize.min,   
          children: [
            TextField(
              controller: tituloController,
              decoration: const InputDecoration(labelText: "Título"),
            ),   
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Descripción"),
            ),   
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("CANCELAR"),
          ),   
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),   
            onPressed: () async {
              if (tituloController.text.isNotEmpty &&
                  descController.text.isNotEmpty) {
                  
                bool ok = await _incidenciaService.reportarIncidencia(
                  widget.obra.id!,
                  tituloController.text,
                  descController.text,
                );   
                if (mounted) Navigator.pop(context);   
                if (ok) _refrescarIncidencias();   
              }
            },
            child: const Text(
              "ENVIAR",
              style: TextStyle(color: Colors.white),
            ),   
          ),
        ],
      ),
    );
  }

  //Método para resolver una incidencia
  void _mostrarDialogoResolver(Incidencia inc) {
    showDialog(
      context: context,   
      builder: (context) => AlertDialog(
        title: const Text("Resolver Incidencia"),   
        content: Text(
          "¿Has solucionado ya el problema: '${inc.titulo}'?",
        ),   
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("NO AÚN"),
          ),   
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),   
            onPressed: () async {
              bool ok = await _incidenciaService.resolverIncidencia(
                inc.id!,
              );   
              if (mounted) Navigator.pop(context);   
              if (ok) _refrescarIncidencias();   
            },
            child: const Text(
              "MARCAR RESUELTA",
              style: TextStyle(color: Colors.white),
            ),   
          ),
        ],
      ),
    );
  }

  //Método para mostrar las incidencias resueltas
  void _mostrarHistoricoResueltas() {
    showModalBottomSheet(
      context: context,   
      isScrollControlled: true,   
      backgroundColor: Colors.white,   
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,   
          padding: const EdgeInsets.all(20),   
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,   
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,   
                children: [
                  const Text(
                    "Histórico de Resueltas",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),   
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),   
                ],
              ),
              const Divider(),   
              const SizedBox(height: 10),   
              Expanded(
                child: FutureBuilder<List<Incidencia>>(
                  future: _incidenciaService.listarIncidenciasResueltas(
                    widget.obra.id!,
                  ),   
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting)
                      return const Center(
                        child: CircularProgressIndicator(),
                      );   
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        
                      return const Center(
                        child: Text(
                          "No hay incidencias resueltas en esta obra.",
                          style: TextStyle(color: Colors.grey),
                        ),
                      );   
                    }
                    final resueltas = snapshot.data!;   
                    return ListView.builder(
                      itemCount: resueltas.length,   
                      itemBuilder: (context, index) {
                        final inc = resueltas[index];   
                        return Card(
                          color: Colors.green[50],   
                          margin: const EdgeInsets.symmetric(
                            vertical: 6,
                          ),   
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),   
                          child: ListTile(
                            title: Text(
                              inc.titulo,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),   
                            subtitle: Text(inc.descripcion),   
                            trailing: const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                            ),   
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
      },
    );
  }
}