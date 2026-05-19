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

  factory Clima.fromJson(Map<String, dynamic> json) {
  // Si por lo que sea no viene el campo 'current', evitamos el crash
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

  /*factory Clima.fromJson(Map<String, dynamic> json) {
    return Clima(
      temp: json['current']['temp_c'].toDouble(),
      condicion: json['current']['condition']['text'],
      iconoUrl: "https:${json['current']['condition']['icon']}",
      viento: json['current']['wind_kph'].toDouble(),
      humedad: json['current']['humidity'],
    );
  }*/
}