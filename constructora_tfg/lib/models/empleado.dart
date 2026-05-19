class Empleado {
  final int? id;
  final String nombre;
  final String cargo;
  final String? telefono; // ¡Añadido!

  Empleado({
    this.id,
    required this.nombre,
    required this.cargo,
    this.telefono,
  });

  // Este método pilla el JSON que manda Spring Boot y lo convierte en objeto Dart
  factory Empleado.fromJson(Map<String, dynamic> json) {
    return Empleado(
      id: json['id'],
      nombre: json['nombre'] ?? '',
      cargo: json['cargo'] ?? 'Operario',
      telefono: json['telefono'], // Mapeamos el nuevo campo
    );
  }

  // Este método convierte el objeto Dart a JSON para enviarlo al servidor (POST/PUT)
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nombre': nombre,
      'cargo': cargo,
      'telefono': telefono,
    };
  }
}