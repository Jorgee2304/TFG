import 'package:constructora_tfg/models/empleado.dart';

//Clase modelo que representa la entidad Empresa
class Empresa {
  final int id;
  final String nombre;
  final String cif;
  final String especialidad;
  final List<Empleado> empleados; 

  Empresa({
    required this.id,
    required this.nombre,
    required this.cif,
    required this.especialidad,
    this.empleados = const [],
  });

  //Esta función convierte el JSON que envía el 
  //servidor en un objeto que Flutter entiende.
  factory Empresa.fromJson(Map<String, dynamic> json) {
    return Empresa(
      id: json['id'],
      nombre: json['nombre'] ?? '',
      cif: json['cif'] ?? '',
      especialidad: json['especialidad'] ?? '',
      // MUY IMPORTANTE: Mira que aquí ponga 'empleados' (en minúsculas)
      empleados: json['personal'] != null
          ? (json['personal'] as List)
                .map((i) => Empleado.fromJson(i))
                .toList()
          : [],
    );
  }
}
