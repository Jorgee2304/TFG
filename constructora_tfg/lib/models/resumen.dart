class ResumenObra {
  final double porcentajeProgreso;
  final int incidenciasAbiertas;
  final int totalTrabajadores;

  ResumenObra({
    required this.porcentajeProgreso,
    required this.incidenciasAbiertas,
    required this.totalTrabajadores,
  });

  factory ResumenObra.fromJson(Map<String, dynamic> json) {
    return ResumenObra(
      // Nos aseguramos de que el porcentaje sea double (0.0 a 1.0)
      porcentajeProgreso: (json['porcentajeProgreso'] ?? 0.0).toDouble(),
      incidenciasAbiertas: json['incidenciasAbiertas'] ?? 0,
      totalTrabajadores: json['totalTrabajadores'] ?? 0,
    );
  }
}