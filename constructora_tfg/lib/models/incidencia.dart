//Clase modelo que representa la entidad Incidencia
class Incidencia {
  final int? id;
  final String titulo;
  final String descripcion;
  String estado;
  final String? fechaCreacion;

  Incidencia({
    this.id,
    required this.titulo,
    required this.descripcion,
    required this.estado,
    this.fechaCreacion,
  });

  //Esta función convierte el JSON que envía el 
  //servidor en un objeto que Flutter entiende.
  factory Incidencia.fromJson(Map<String, dynamic> json) {
    return Incidencia(
      id: json['id'],
      titulo: json['titulo'] ?? '',
      descripcion: json['descripcion'] ?? '',
      estado: json['estado'] ?? 'PENDIENTE',
      fechaCreacion:
          json['fecha_creacion'] ?? json['fechaCreacion'], // Por si acaso
    );
  }
}
