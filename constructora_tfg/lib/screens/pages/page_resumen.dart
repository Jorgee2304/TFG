// ignore_for_file: dead_null_aware_expression

import 'package:constructora_tfg/models/clima.dart';
import 'package:constructora_tfg/services/clima_service.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/obra.dart';
import '../../models/resumen.dart';
import '../../services/resumen_service.dart';

//pagina dedicada a mostrar el resumen de la obra seleccionad
class PageResumen extends StatefulWidget {
  final Obra obra;
  final bool esAdmin;
  const PageResumen({super.key, required this.obra, required this.esAdmin});

  @override
  State<PageResumen> createState() => _PageResumenState();
}

class _PageResumenState extends State<PageResumen> {
  final ResumenService _resumenService = ResumenService();
  late Future<Clima?> _climaFuture;
  ResumenObra? _resumen;
  bool _cargando = true;

  @override
  void initState() {
    super.initState();

    //Cargamos los datos para la API del tiempo
    String ciudad = (widget.obra.localidad ?? "").trim();
    if (ciudad.isEmpty) {
      ciudad = '';
    }
    _climaFuture = ClimaService().obtenerClima(ciudad);
    _cargarDatos();
  }

  @override
  Widget build(BuildContext context) {
    if (_cargando) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_resumen == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 60),
              const Text("No se han podido cargar los datos de la obra"),
              ElevatedButton(
                onPressed: _cargarDatos,
                child: const Text("Reintentar"),
              ),
            ],
          ),
        ),
      );
    }

    double progreso = _resumen?.porcentajeProgreso ?? 0.0;

    return SingleChildScrollView(
      child: Column(
        children: [
          //CABECERA CON IMAGEN, NOMBRE Y UBICACIÓN
          Stack(
            children: [
              Container(
                height: 220,
                width: double.infinity,
                child: Image.asset(
                  _obtenerImagenFase(progreso),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.blueGrey,
                    child: const Icon(
                      Icons.architecture,
                      size: 80,
                      color: Colors.white24,
                    ),
                  ),
                ),
              ),
              Container(
                height: 220,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.obra.nombre.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: Colors.white70,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            "${widget.obra.direccion}, ${widget.obra.localidad ?? ''}",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //BLOQUE DEL CLIMA
                FutureBuilder<Clima?>(
                  future: _climaFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: LinearProgressIndicator());
                    }
                    if (!snapshot.hasData || snapshot.data == null) {
                      return const SizedBox();
                    }
                    final clima = snapshot.data!;

                    bool avisoViento = clima.viento > 45;
                    List<Widget> avisos = [];

                    if (clima.viento > 45) {
                      avisos.add(
                        _buildAlertaIcon(
                          Icons.vaping_rooms,
                          "Viento fuerte: ¡Cuidado con la grúa!",
                          Colors.orange,
                        ),
                      );
                    }
                    if (clima.temp < 4) {
                      avisos.add(
                        _buildAlertaIcon(
                          Icons.ac_unit,
                          "Riesgo de helada: Cuidado al hormigonar",
                          Colors.blue,
                        ),
                      );
                    }
                    if (clima.condicion.toLowerCase().contains("lluvia")) {
                      avisos.add(
                        _buildAlertaIcon(
                          Icons.umbrella,
                          "Lluvia detectada: Revisa trabajos exteriores",
                          Colors.indigo,
                        ),
                      );
                    }

                    return Card(
                      elevation: 4,
                      color: avisoViento
                          ? Colors.orange.shade50
                          : Colors.blue.shade50,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Image.network(clima.iconoUrl, width: 50),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${clima.temp.round()}°C - ${clima.condicion}",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "Viento: ${clima.viento} km/h | Humedad: ${clima.humedad}%",
                                    style: TextStyle(
                                      color: avisoViento
                                          ? Colors.red
                                          : Colors.grey.shade700,
                                      fontSize: 13,
                                    ),
                                  ),
                                  if (avisos.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 8.0),
                                      child: Column(children: avisos),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 15),

                //TARJETA DE PROGRESO
                _buildCardEstado(progreso),

                const SizedBox(height: 15),

                //AVISO DE INCIDENCIAS
                if (_resumen!.incidenciasAbiertas > 0)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.warning, color: Colors.red),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Atención: ${_resumen!.incidenciasAbiertas} incidencias pendientes",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 20),

                //Tarjetas de información
                Row(
                  children: [
                    Expanded(
                      child: _buildSmallInfo(
                        "Trabajadores",
                        "${_resumen?.totalTrabajadores ?? 0}",
                        Icons.people,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildSmallInfo(
                        "Fecha Inicio",
                        widget.obra.fechaInicio ?? "Sin fecha",
                        Icons.calendar_today,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                //MAPA INTERACTIVO
                const Text(
                  "Ubicación",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                _buildMapaInteractivo(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //Método para cargar todos los datos del resumen de dicha obra
  void _cargarDatos() async {
    final res = await _resumenService.obtenerResumen(widget.obra.id);
    if (mounted) {
      setState(() {
        _resumen = res;
        _cargando = false;
      });
    }
  }

  //Método que una vez se pulsa en el boton de la ubicación
  //se abre el mapa en el dispositivo
  Future<void> _abrirMapa() async {
    final String direccion = widget.obra.direccion;
    final String localidad = widget.obra.localidad ?? "Teruel";

    final String googleUrl =
        "https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent('$direccion, $localidad')}";

    try {
      final Uri uri = Uri.parse(googleUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("No se pudo abrir el mapa: $e")));
    }
  }

  //Método que crea una barra de progreso dependiendo la obra
  Widget _buildCardEstado(double progreso) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Progreso Real",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  "${(progreso)}%",
                  style: const TextStyle(
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progreso/100,
                minHeight: 12,
                backgroundColor: Colors.grey[200],
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Colors.deepOrange,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Widgwt usado para poner datos claves en tarjetas pequeñas.
  Widget _buildSmallInfo(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepOrange, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //Widegt que muestra un punto de entrada visual para servicios de geolocalización
  Widget _buildMapaInteractivo() {
    return InkWell(
      onTap: _abrirMapa,
      child: Container(
        height: 160,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [Colors.blueGrey.shade200, Colors.blueGrey.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, color: Colors.redAccent, size: 55),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 2),
                ],
              ),
              child: const Text(
                "ABRIR UBICACIÓN EN GPS",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Widget de aviso rápido para mostrar estados, incidencias o advertencias.
  Widget _buildAlertaIcon(IconData icono, String texto, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icono, color: color, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              texto,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  //Método que cambia la imágen dependiendo del progreso
  String _obtenerImagenFase(double progreso) {
    if (progreso < 15) {
      return "assets/imagenes/cimentacion-terreno-img.jpg";
    } else if (progreso < 45) {
      return "assets/imagenes/encofrado-que-es.webp";
    } else if (progreso < 80) {
      return "assets/imagenes/casa-construccion-propiedades-costos.webp";
    } else {
      return "assets/imagenes/casas-prefabricadas-en-asturias-llanes-1.jpg";
    }
  }
}
