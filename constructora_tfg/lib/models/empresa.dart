import 'package:constructora_tfg/models/empleado.dart';

class Empresa {
  final int id;
  final String nombre;
  final String cif;
  final String especialidad;
  final List<Empleado> empleados; // La lista que viene de Java

  Empresa({
    required this.id,
    required this.nombre,
    required this.cif,
    required this.especialidad,
    this.empleados = const [],
  });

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
