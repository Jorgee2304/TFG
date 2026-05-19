import 'package:constructora_tfg/screens/pages/page_documentos.dart';
import 'package:constructora_tfg/screens/pages/page_gestion.dart';
import 'package:constructora_tfg/screens/pages/page_empresas.dart';
import 'package:constructora_tfg/screens/pages/page_resumen.dart';
import 'package:flutter/material.dart';
import '../models/obra.dart';

class AdminScreen extends StatefulWidget {
  final Obra obraSeleccionada;
  const AdminScreen({super.key, required this.obraSeleccionada});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  int _currentIndex = 0; // Para saber qué pestaña está activa

  @override
  Widget build(BuildContext context) {
    // Lista de las Pagees (las iremos rellenando)
    final List<Widget> _Pagees = [
      PageResumen(
        obra: widget.obraSeleccionada,
      ), // <-- Nueva: Fotos, Mapa, Progreso
      PageEmpresas(obra: widget.obraSeleccionada), // <-- Lista de trabajadores
      PageDocumentos(obra: widget.obraSeleccionada), // <-- PDFs y Planos
      PageGestion(
        obra: widget.obraSeleccionada,
      ), // <-- Incidencias + Configuración de fases
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.obraSeleccionada.nombre),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      // El body cambia según el índice del menú
      body: _Pagees[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Cambiamos de pestaña
          });
        },
        type: BottomNavigationBarType
            .fixed, // Obligatorio para más de 3 elementos
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Resumen",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.engineering),
            label: "Empresas",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.folder), label: "Documentos"),
          BottomNavigationBarItem(
            icon: Icon(Icons.construction),
            label: "Gestión",
          ), // Icono de martillo/llave
        ],
      ),
    );
  }
}
