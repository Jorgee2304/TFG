//Clase modelo que representa la entidad Documento
class Documento {
  final int id;
  final String nombre;
  final String tipo;
  final String fechaSubida;
  final String url;


  Documento({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.fechaSubida,
    required this.url,
  });

  //Esta función convierte el JSON que envía el 
  //servidor en un objeto que Flutter entiende.
  factory Documento.fromJson(Map<String, dynamic> json) {
    return Documento(
      id: json['id'],
      nombre: json['nombre'] ?? "",
      tipo: json['tipo'] ?? "",
      fechaSubida: json['fechaSubida'] ?? "",
      url: json['url'] ?? "",
    );
  }
}
