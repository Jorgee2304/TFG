import 'package:constructora_tfg/services/incidencia_servide.dart';
import 'package:flutter/material.dart';
import '../models/obra.dart';
import '../models/incidencia.dart';

class DetalleObraScreen extends StatefulWidget {
  final Obra obra;
  const DetalleObraScreen({super.key, required this.obra});

  @override
  State<DetalleObraScreen> createState() => _DetalleObraScreenState();
}

class _DetalleObraScreenState extends State<DetalleObraScreen> {
  final IncidenciaService _incidenciaService = IncidenciaService();
  late Future<List<Incidencia>> _incidenciasFuture;

  @override
  void initState() {
    super.initState();
    _incidenciasFuture = _incidenciaService.listarPorObra(widget.obra.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.obra.nombre)),
      body: Column(
        children: [
          // Info de la obra
          ListTile(
            title: const Text("Dirección", style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(widget.obra.direccion),
            leading: const Icon(Icons.location_on),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("Incidencias Reportadas", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          // Lista de incidencias
          Expanded(
            child: FutureBuilder<List<Incidencia>>(
              future: _incidenciasFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                if (snapshot.data!.isEmpty) return const Center(child: Text("Sin incidencias"));
                
                return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final inc = snapshot.data![index];
                    return ListTile(
                      title: Text(inc.titulo),
                      subtitle: Text(inc.descripcion),
                      trailing: Chip(label: Text(inc.estado.name)),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () { /* Aquí abriremos un diálogo para crear incidencia */ },
        child: const Icon(Icons.add_alert),
      ),
    );
  }
}