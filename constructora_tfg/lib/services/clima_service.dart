import 'package:constructora_tfg/models/clima.dart';
import 'package:dio/dio.dart';

class ClimaService {
  final String _apiKey = "ff108081426d4ae9ba375748261205";
  final Dio _dio = Dio();

  Future<Clima?> obtenerClima(String ciudad) async {
    try {
      final response = await _dio.get(
        "https://api.weatherapi.com/v1/current.json?key=$_apiKey%20&q=$ciudad&lang=es"
        //queryParameters: {"key": "TU_API_KEY_AQUI", "q": ciudad, "lang": "es"},
      );

      // Solo intentamos parsear si el servidor responde con un 200 (OK)
      if (response.statusCode == 200 && response.data != null) {
        return Clima.fromJson(response.data);
      } else {
        print("⚠️ La API respondió con error: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("❌ Error de red o API Key: $e");
      return null;
    }
  }
}
