import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/obra.dart';
import '../../models/documento.dart';
import '../../services/documento_service.dart';

class PageDocumentos extends StatefulWidget {
  final Obra obra;
  const PageDocumentos({super.key, required this.obra});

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

  // Método para cargar o actualizar la lista
  void _refrescarDocs() {
    setState(() {
      _documentosFuture = _docService.listarPorObra(widget.obra.id!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: FutureBuilder<List<Documento>>(
        future: _documentosFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return _buildErrorState();
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return _buildEmptyState();
          }

          final docs = snapshot.data!;
          return RefreshIndicator(
            onRefresh: () async => _refrescarDocs(),
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: docs.length,
              itemBuilder: (context, index) => _buildItemDoc(docs[index]),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _subirArchivo,
        label: const Text("SUBIR DOCUMENTO"),
        icon: const Icon(Icons.upload_file),
        backgroundColor: Colors.deepOrange,
      ),
    );
  }

  // --- WIDGETS DE LA INTERFAZ ---

  Widget _buildItemDoc(Documento doc) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: _getIconForType(doc.tipo),
        title: Text(
          doc.nombre,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("${doc.tipo} • ${doc.fechaSubida}"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.visibility, color: Colors.blue),
              onPressed: () => _abrirDoc(doc),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: () => _confirmarBorrado(doc),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_open, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 10),
          const Text(
            "No hay documentos en esta obra",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return const Center(
      child: Text(
        "Error al conectar con el servidor",
        style: TextStyle(color: Colors.red),
      ),
    );
  }

  // --- LÓGICA DE ICONOS ---

  Widget _getIconForType(String tipo) {
    switch (tipo.toUpperCase()) {
      case 'PLANO':
        return const Icon(Icons.architecture, color: Colors.blue, size: 35);
      case 'LICENCIA':
        return const Icon(Icons.verified_user, color: Colors.teal, size: 35);
      case 'CONTRATO':
        return const Icon(Icons.gavel, color: Colors.brown, size: 35);
      case 'PRESUPUESTO':
        return const Icon(Icons.request_quote, color: Colors.green, size: 35);
      default:
        return const Icon(Icons.description, color: Colors.grey, size: 35);
    }
  }

  // --- ACCIONES (SUBIR, ABRIR, BORRAR) ---

  Future<void> _subirArchivo() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png', 'xlsx'],
    );

    if (result != null && result.files.single.path != null) {
      File file = File(result.files.single.path!);

      // Diálogo para elegir el tipo de ENUM
      String? tipoElegido = await showDialog<String>(
        context: context,
        builder: (context) => SimpleDialog(
          title: const Text("Selecciona el tipo"),
          children: ["PLANO", "LICENCIA", "CONTRATO", "PRESUPUESTO", "OTROS"]
              .map(
                (t) => SimpleDialogOption(
                  onPressed: () => Navigator.pop(context, t),
                  child: Text(t),
                ),
              )
              .toList(),
        ),
      );

      if (tipoElegido != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Subiendo...")));

        bool exito = await _docService.subirArchivo(
          file,
          widget.obra.id!,
          tipoElegido,
        );

        if (exito) {
          _refrescarDocs();
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("✅ ¡Subido!"),
                backgroundColor: Colors.green,
              ),
            );
          }
        }
      }
    }
  }

  Future<void> _abrirDoc(Documento doc) async {
    final Uri url = Uri.parse(doc.url);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("No se pudo abrir el archivo")),
        );
      }
    }
  }

  Future<void> _confirmarBorrado(Documento doc) async {
    bool? borrar = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text("¿Eliminar archivo?"),
        content: Text("¿Estás seguro de borrar ${doc.nombre}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text("CANCELAR"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text("BORRAR", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (borrar == true) {
      bool ok = await _docService.eliminarDocumento(doc.id!);
      if (ok) {
        _refrescarDocs();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Archivo eliminado"),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    }
  }
}
