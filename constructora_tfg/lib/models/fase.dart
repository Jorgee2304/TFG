//Clase modelo que representa la entidad Fase
class Fase {
  final int? id;
  final String nombre;
  int porcentaje; 
  String estado;
  final int? obraId;

  Fase({
    this.id,
    required this.nombre,
    required this.porcentaje,
    required this.estado,
    this.obraId,
  });

  //Esta función convierte el JSON que envía el 
  //servidor en un objeto que Flutter entiende.
  factory Fase.fromJson(Map<String, dynamic> json) {
    return Fase(
      id: json['id'],
      nombre: json['nombre'] ?? '',
      porcentaje: json['porcentaje'] ?? 0,
      estado: json['estado'] ?? 'PENDIENTE', 
      obraId: json['obra_id'] ?? json['obraId'],
    );
  }
}