//Calse modelo que representa la API del Clima
class Clima {
  final double temp;
  final String condicion;
  final String iconoUrl;
  final double viento;
  final int humedad;

  Clima({
    required this.temp,
    required this.condicion,
    required this.iconoUrl,
    required this.viento,
    required this.humedad,
  });

  //Esta función convierte el JSON que envía el 
  //servidor en un objeto que Flutter entiende.
  factory Clima.fromJson(Map<String, dynamic> json) {
  if (json['current'] == null) {
    throw Exception("Respuesta de la API incompleta");
  }
  
  return Clima(
    temp: (json['current']['temp_c'] ?? 0.0).toDouble(),
    condicion: json['current']['condition']['text'] ?? "Sin datos",
    iconoUrl: "https:${json['current']['condition']['icon']}",
    viento: (json['current']['wind_kph'] ?? 0.0).toDouble(),
    humedad: (json['current']['humidity'])
  );
}
}