//Clase modelo que representa la entidad Empleado
class Empleado {
  final int? id;
  final String nombre;
  final String cargo;
  final String? telefono; 

  Empleado({
    this.id,
    required this.nombre,
    required this.cargo,
    this.telefono,
  });

  //Esta función convierte el JSON que envía el 
  //servidor en un objeto que Flutter entiende.  
  factory Empleado.fromJson(Map<String, dynamic> json) {
    return Empleado(
      id: json['id'],
      nombre: json['nombre'] ?? '',
      cargo: json['cargo'] ?? 'Operario',
      telefono: json['telefono'], // Mapeamos el nuevo campo
    );
  }

  //Esta función envía los datos al servidor
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nombre': nombre,
      'cargo': cargo,
      'telefono': telefono,
    };
  }
}