// ignore_for_file: unnecessary_non_null_assertion

import 'package:constructora_tfg/models/empresa.dart';
import 'package:constructora_tfg/models/obra.dart';
import 'package:constructora_tfg/services/empresa_service.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

//Clase que muestra las empresas y trabajadores de cada obra
class PageEmpresas extends StatefulWidget {
  final Obra obra;
  final bool esAdmin;

  const PageEmpresas({super.key, required this.obra, required this.esAdmin});

  @override
  State<PageEmpresas> createState() => _PageEmpresasState();
}

class _PageEmpresasState extends State<PageEmpresas> {
  final EmpresaService _empresaService = EmpresaService();
  late Future<List<Empresa>> _futureEmpresas;

  @override
  void initState() {
    super.initState();
    // Cargamos las empresas de esta obra al iniciar
    _futureEmpresas = _empresaService.listarPorObra(widget.obra.id!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Empresa>>(
        future: _futureEmpresas,
        builder: (context, snapshot) {
          //Verificamos que se hayan obtenido bien los datos
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.deepOrange),
            );
            //En caso de error, mostramos el fallo
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('No hay empresas asignadas a esta obra.'),
            );
          }

          final empresas = snapshot.data!;

          //Creamos cada carta, según las empresas
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: empresas.length,
            itemBuilder: (context, index) {
              final empresa = empresas[index];
              return _buildCardEmpresa(empresa);
            },
          );
        },
      ),
    );
  }

  //Widget para crear cada Carta de empresa
  Widget _buildCardEmpresa(Empresa empresa) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: Colors.deepOrange.shade100,
          child: const Icon(Icons.business, color: Colors.deepOrange),
        ),
        title: Text(
          empresa.nombre,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(empresa.especialidad),
        childrenPadding: const EdgeInsets.all(16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          const Text(
            "Personal Asignado:",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
          ),
          const SizedBox(height: 10),
          //Listamos los empleados que vienen dentro de la empresa
          ...empresa.empleados.map(
            (empleado) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.person, color: Colors.blueGrey),
              title: Text(empleado.nombre),
              subtitle: Text(empleado.cargo),
              trailing: empleado.telefono != null
                  ? IconButton(
                      icon: const Icon(Icons.phone, color: Colors.green),
                      //Al pulsar el boton de llamar, se abre la
                      //app de telefono para realizar la llamada
                      onPressed: () async {
                        final Uri telefonoUri = Uri(
                          scheme: 'tel',
                          path: empleado
                              .telefono,
                        );
                        if (await canLaunchUrl(telefonoUri)) {
                          await launchUrl(telefonoUri);
                        } else {
                          //En caso de que no se pueda acceder, muestra mensaje
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("No se puede realizar la llamada"),
                            ),
                          );
                        }
                      },
                    )
                  : null,
            ),
          ),
          //En caso de que no haya empleados, mostramos que la empresa esta vacía
          if (empresa.empleados.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 8.0),
              child: Text("No hay operarios registrados."),
            ),
        ],
      ),
    );
  }
}
