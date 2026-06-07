// ignore_for_file: unnecessary_non_null_assertion

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/obra.dart';
import '../../models/documento.dart';
import '../../services/documento_service.dart';

//Clase que muestra los documentos de la obra 
class PageDocumentos extends StatefulWidget {
  final Obra obra;
  final bool esAdmin;
  const PageDocumentos({super.key, required this.obra, required this.esAdmin});

  @override
  State<PageDocumentos> createState() => _PageDocumentosState();
}

class _PageDocumentosState extends State<PageDocumentos> {
  final DocumentoService _docService = DocumentoService();
  late Future<List<Documento>> _documentosFuture;

  @override
  void initState() {
    super.initState();
    _refrescarDocs();
  }

  //Método que actualiza la lista de los documentos
  void _refrescarDocs() {
    setState(() {
      _documentosFuture = _docService.listarPorObra(widget.obra.id!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Documento>>(
        future: _documentosFuture,
        builder: (context, snapshot) {
          //Verificamos que se hayan obtenido bien los datos
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return _buildEmptyState();
          }
          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) => _buildItemDoc(snapshot.data![index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepOrange,
        //Muestar una carta para confirmar la acción
        onPressed: () => _mostrarDialogoFormulario(),
        child: const Icon(Icons.upload_file, color: Colors.white),
      ),
    );
  }

  //Crea una carta por cada documneto en dicha obra,
  //mostrando el nombre y tipo de documento
  Widget _buildItemDoc(Documento doc) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: _getIconForType(doc.tipo),
        title: Text(doc.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Tipo: ${doc.tipo}"),
        trailing: widget.esAdmin
            ? IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                onPressed: () => _confirmarBorrado(doc),
              )
            : const Icon(Icons.open_in_new, color: Colors.blue),
        onTap: () => _abrirDoc(doc),
      ),
    );
  }

  //Método que confirma el borrado de dicho docuemnto
  void _confirmarBorrado(Documento doc) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Eliminar documento"),
        content: Text("¿Seguro que quieres borrar '${doc.nombre}'?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(context);
              bool exito = await _docService.borrarDocumento(doc.id!);
              if (exito) {
                _refrescarDocs();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Eliminado correctamente"), backgroundColor: Colors.green),
                );
              }
            },
            child: const Text("Eliminar", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  //Método que dependiendo el tipo de docuemnto, selecciona su icono
  Widget _getIconForType(String tipo) {
    switch (tipo.toUpperCase()) {
      case 'PLANO': return const Icon(Icons.architecture, color: Colors.blue, size: 35);
      case 'LICENCIA': return const Icon(Icons.verified_user, color: Colors.teal, size: 35);
      case 'CONTRATO': return const Icon(Icons.gavel, color: Colors.brown, size: 35);
      default: return const Icon(Icons.description, color: Colors.grey, size: 35);
    }
  }

  //Método para abrir documentos
  Future<void> _abrirDoc(Documento doc) async {
    final Uri url = Uri.parse(doc.url);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  //Método que indica que no hay documentos en la obra
  Widget _buildEmptyState() {
    return const Center(child: Text("No hay documentos"));
  }

  //Método para cargar documentos
  void _mostrarDialogoFormulario() {
  final _formKey = GlobalKey<FormState>();
  String nombre = "";
  String url = "";
  String? tipoSeleccionado = "PLANO"; 
  final List<String> tipos = ["PLANO", "LICENCIA", "CONTRATO", "PRESUPUESTO", "OTRO"];

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Registrar Nuevo Documento"),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: "Nombre del documento"),
              onSaved: (val) => nombre = val!,
              validator: (val) => val!.isEmpty ? "Campo obligatorio" : null,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: "URL del archivo (PDF)"),
              onSaved: (val) => url = val!,
              validator: (val) => val!.isEmpty ? "Campo obligatorio" : null,
            ),
            DropdownButtonFormField<String>(
              value: tipoSeleccionado,
              decoration: const InputDecoration(labelText: "Tipo de documento"),
              items: tipos.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
              onChanged: (val) => tipoSeleccionado = val,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              _formKey.currentState!.save();
              _docService.guardarDocumento(
                obraId: widget.obra.id,
                nombre: nombre,
                tipo: tipoSeleccionado!,
                url: url
              ).then((_) {
                Navigator.pop(context);
                _refrescarDocs();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Documento registrado con éxito")),
                );
              });
            }
          },
          child: const Text("Guardar"),
        ),
      ],
    ),
  );
}
}