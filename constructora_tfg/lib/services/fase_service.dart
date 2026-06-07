import 'package:constructora_tfg/config/constants.dart';
import 'package:constructora_tfg/models/fase.dart';
import 'package:dio/dio.dart';

//Servicio dedicado a la gestión de las fases
class FaseService {

  //Inicializamos el cliente de RED
  final Dio _dio = Dio(
    BaseOptions(

      //Usamos la URL raiz del servidor
      baseUrl: Constants.apiBaseUrl,

      //Tiempo maximo para establecer conexión
      connectTimeout: const Duration(seconds: 15),

      //Tiempo máximo para recibir la respuesta
      receiveTimeout: const Duration(seconds: 13),
    ),
  );

  //Método GET: Lista las fases de una obra en concreto.
  Future<List<Fase>> listarFases(int obraId) async {
    try {
      //Realizamos la peticion al endpoint
      //filtrando por el identificador de la obra
      final response = await _dio.get("/fase/obra/$obraId");

      //Verificación de la respuesta
      if(response.statusCode == 200){

        List<dynamic> data = response.data;
        //Transformamos el JSON recibido en el modelo Fase
        return data.map((json) => Fase.fromJson(json)).toList();
      }
    } catch (e) {
      //En caso de error, capturamos los fallos
      print("Error listando las fases de la obra $obraId: $e");
    }

    //En caso de error devolvemos una lista vacía
    return [];
  }

  //Método PUT: Actualiza el estado de un fase.
  Future<bool> actualizarFase(int faseId, int value) async {
    try {
      //Enviamos el endopint, añadiendo el nuevo
      //porcentaje de la fase
      final response = await _dio.put("/fase/$faseId/estado",
        queryParameters: {"porcentaje": value},
      );
      //Verificación de la respueta
      return response.statusCode == 200;
    } catch (e) {
      //Capturamos los errores de la consulta y
      //devolvemos falso en casi de error
      print("Error al actualizar la Fase $faseId: $e");
      return false;
    }
  }
}
