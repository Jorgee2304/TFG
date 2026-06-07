//Clase modelo que respresenta la entidad Obra
class Obra {
  final int id;
  final String nombre;
  final String direccion;
  final String localidad;
  final double? presupuesto;
  final String? fechaInicio;

  Obra({
    required this.id,
    required this.nombre,
    required this.direccion,
    required this.localidad,
    required this.presupuesto,
    required this.fechaInicio
  });

  //Esta función convierte el JSON que envía el 
  //servidor en un objeto que Flutter entiende.
  factory Obra.fromJson(Map<String, dynamic> json){
    return Obra(
      id: json['id'],
      nombre: json['nombre'] ?? 'Sin nombre',
      direccion: json['direccion'] ?? 'Sin dirección',
      localidad: json['localidad'] ?? '',
      presupuesto: json['presupuesto']?.toDouble(),
      fechaInicio: json['fechaInicio'],
    );
  }
}