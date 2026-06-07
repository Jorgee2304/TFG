import 'package:constructora_tfg/models/obra.dart';
import 'package:constructora_tfg/screens/pages/page_documentos.dart';
import 'package:constructora_tfg/screens/pages/page_empresas.dart';
import 'package:constructora_tfg/screens/pages/page_gestion.dart';
import 'package:constructora_tfg/screens/pages/page_resumen.dart';
import 'package:flutter/material.dart';

//Clase que gestiona los detalles de las obras,
//tiene un menú inferior para mostrar sus páginas
class DetalleObraScreen extends StatefulWidget {
  final Obra obra;
  final bool esAdmin;

  const DetalleObraScreen({super.key, required this.obra, required this.esAdmin});

  @override
  State<DetalleObraScreen> createState() => _DetalleObraScreenState();
}

class _DetalleObraScreenState extends State<DetalleObraScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Definimos las páginas que vamos a mostrar
    final List<Widget> pages = [
      PageResumen(obra: widget.obra, esAdmin: widget.esAdmin),
      PageEmpresas(obra: widget.obra, esAdmin: widget.esAdmin),
      PageDocumentos(obra: widget.obra, esAdmin: widget.esAdmin),
      PageGestion(obra: widget.obra, esAdmin: widget.esAdmin),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(widget.obra.nombre)),
      
      //El cuerpo cambia según la pestaña seleccionada
      body: pages[_currentIndex],

      //Menú inferior para seleccionar las pestañas
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, 
        currentIndex: _currentIndex,
        selectedItemColor: Colors.deepOrange,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "Resumen"),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: "Empresas"),
          BottomNavigationBarItem(icon: Icon(Icons.description), label: "Docs"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Gestión"),
        ],
      ),
    );
  }
}