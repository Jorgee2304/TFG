import 'package:constructora_tfg/config/constants.dart';
import 'package:dio/dio.dart';
import '../models/resumen.dart';

//Clase de servicio dedicada a usar los endpoints
//relacionados con el resumen de las obras.
class ResumenService {
  
  //Inicializamos el cliente de RED
  final Dio _dio = Dio(
    BaseOptions(

      //Usamos la URL raiz del servidor
      baseUrl: Constants.apiBaseUrl,

      //Tiempo maximo para establecer conexión
      connectTimeout: const Duration(seconds: 15),

      //Tiempo máximo para recibir la respuesta
      receiveTimeout: const Duration(seconds: 13),
    ));

  //Método GET: solicita el resumen de la obra seleccionada.
  //Devuelve un Future<ResumenObra> con los datos de la obra.
  Future<ResumenObra?> obtenerResumen(int id) async {
    try {
      //Realiza una peticion GET incluyendo el Id de la obra 
      // La palabra 'await' detiene la ejecución de este método hasta que el servidor de Java responda.
      final response = await _dio.get("/obra/$id/resumen",); 

      //Verificación de la respuesta
      if (response.statusCode == 200) {

        //Parseamos los datos recibidos, en un ResumenObra.
        return ResumenObra.fromJson(response.data);
      }
    } catch (e) {
      //Si el servidor esta apagado o la consulta no es correcta,
      //el catch atrapa el error y lo imprime por consola. 
      print("Error en Service al obtener el resumen de la obra: $e");
    }

    //En caso de error, no devolvemos nada.
    return null;
  }
}
