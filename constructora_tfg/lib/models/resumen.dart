//Clase modelo que representa la entidad ResumenObraDTO
class ResumenObra {
  final double porcentajeProgreso;
  final int incidenciasAbiertas;
  final int totalTrabajadores;

  ResumenObra({
    required this.porcentajeProgreso,
    required this.incidenciasAbiertas,
    required this.totalTrabajadores,
  });

  //Esta función convierte el JSON que envía el 
  //servidor en un objeto que Flutter entiende.
  factory ResumenObra.fromJson(Map<String, dynamic> json) {
    return ResumenObra(
      porcentajeProgreso: (json['porcentajeProgreso'] ?? 0.0).toDouble(),
      incidenciasAbiertas: json['incidenciasAbiertas'] ?? 0,
      totalTrabajadores: json['totalTrabajadores'] ?? 0,
    );
  }
}