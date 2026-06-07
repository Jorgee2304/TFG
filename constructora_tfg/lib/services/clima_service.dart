import 'package:constructora_tfg/models/clima.dart';
import 'package:dio/dio.dart';

//Clase de servicio, encargada de consumir datos de la API.
class ClimaService {
  
  //Inicializamos nuestra clave para poder usar la API
  final String _apiKey = "ff108081426d4ae9ba375748261205";

  //Inicializamos el cliente de RED
  final Dio _dio = Dio();

  //Método GET: Obtiene el tiempo actual de un lugar exacto.
  Future<Clima?> obtenerClima(String ciudad) async {
    try {
      //Enviamos el endpoint, añadiendo la clave de la API,
      //también pasamos el nombre de la ciudad, para mostrar el teimpo.
      final response = await _dio.get(
        "https://api.weatherapi.com/v1/current.json?key=$_apiKey%20&q=$ciudad&lang=es"
      );

      //Verificación de la respuesta
      if (response.statusCode == 200 && response.data != null) {

        //Mapeamos la respuesta en nuestra clase CLima.
        return Clima.fromJson(response.data);
      }
    } catch (e) {
      //En caso de error, capturamos los fallos
      print("Error al conectar con el servicio meteorológico: $e");
    }
    //En caso de error devolvemos una lista vacía
    return null;
  }
}
