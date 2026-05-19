import 'package:flutter/material.dart';
import '../../models/obra.dart';

class PageGestion extends StatefulWidget {
  final Obra obra;
  const PageGestion({super.key, required this.obra});

  @override
  State<PageGestion> createState() => _PageGestionState();
}

class _PageGestionState extends State<PageGestion> {
  // Lista temporal (Luego vendrá de la API de Fases)
  List<Map<String, dynamic>> fases = [
    {"nombre": "Cimentación", "porcentaje": 20, "isDone": true},
    {"nombre": "Estructura Principal", "porcentaje": 30, "isDone": false},
    {"nombre": "Instalaciones", "porcentaje": 25, "isDone": false},
    {"nombre": "Acabados", "porcentaje": 25, "isDone": false},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- BLOQUE 1: INCIDENCIAS ---
          _buildTituloPage("🚨 Gestión de Incidencias"),
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.redAccent,
                child: Icon(Icons.add_alert, color: Colors.white),
              ),
              title: const Text("Reportar nuevo problema", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text("Notifica averías o falta de material"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: _mostrarDialogoIncidencia, // 🚩 Llamamos al diálogo
            ),
          ),
          
          const SizedBox(height: 25),

          // --- BLOQUE 2: CONTROL DE FASES ---
          _buildTituloPage("⚙️ Ajustes de Progreso"),
          const Text(
            "Marca las fases completadas para actualizar el progreso global de la obra.", 
            style: TextStyle(color: Colors.grey, fontSize: 13)
          ),
          const SizedBox(height: 15),
          
          // Generamos la lista de fases dinámicamente
          ...fases.map((fase) => _buildFaseItem(fase)).toList(),
        ],
      ),
    );
  }

  Widget _buildTituloPage(String titulo) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(titulo, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildFaseItem(Map<String, dynamic> fase) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: CheckboxListTile(
        title: Text(fase['nombre'], style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text("Aporta un ${fase['porcentaje']}% al total"),
        value: fase['isDone'],
        activeColor: Colors.deepOrange,
        onChanged: (bool? value) {
          setState(() {
            fase['isDone'] = value;
            // 🚩 Aquí llamarás al FaseService para actualizar en la BD
          });
        },
      ),
    );
  }

  // --- DIÁLOGO PARA REPORTAR INCIDENCIA ---
  void _mostrarDialogoIncidencia() {
    String urgencia = "MEDIA";
    final TextEditingController tituloController = TextEditingController();
    final TextEditingController descController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("🚨 Nueva Incidencia"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: tituloController, decoration: const InputDecoration(labelText: "Título (Ej: Tubo roto)")),
            TextField(controller: descController, decoration: const InputDecoration(labelText: "Descripción")),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              value: urgencia,
              items: ["BAJA", "MEDIA", "ALTA"].map((u) => DropdownMenuItem(value: u, child: Text(u))).toList(),
              onChanged: (val) => urgencia = val!,
              decoration: const InputDecoration(labelText: "Nivel de Urgencia"),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("CANCELAR")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              // Aquí enviarás los datos al IncidenciaService
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("✅ Incidencia reportada correctamente"), backgroundColor: Colors.redAccent)
              );
            },
            child: const Text("ENVIAR REPORTE", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}