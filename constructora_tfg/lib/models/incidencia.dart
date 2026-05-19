enum EstadoIncidencia{PENDIENTE, EN_PROCESO, RESUELTA}

class Incidencia{
  final int? id;
  final String titulo;
  final String descripcion;
  final EstadoIncidencia estado;
  final DateTime? fechaCreacion;

  Incidencia({
    this.id,
    required this.titulo,
    required this.descripcion,
    this.estado = EstadoIncidencia.PENDIENTE,
    this.fechaCreacion,
  });

  factory Incidencia.fromJson(Map<String, dynamic> json){
    return Incidencia(
      id: json['id'],
      titulo: json['titulo'],
      descripcion: json['descripcion'],
      estado: EstadoIncidencia.values.firstWhere((e) => e.name == json['estado']),
      fechaCreacion: DateTime.parse(json['fechaCreacion']),
    
    );
  }
}