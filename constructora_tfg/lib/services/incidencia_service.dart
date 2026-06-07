import 'package:constructora_tfg/config/constants.dart';
import 'package:constructora_tfg/models/incidencia.dart';
import 'package:dio/dio.dart';

//Clase de servicio encargada de la comunicación HTTP
//para listar y crear incidencias.
class IncidenciaService {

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

  //Métdodo POST: Reportamos una nueva incidencia de dicha obra.
  Future<bool> reportarIncidencia(int obraId, String titulo, String descripcion) async {
    try {
      //Apuntamos al endpoint, inyectandole los datos de dicha incidencia,
      //así como el identificador de la obra. 
      final response = await _dio.post("/incidencias/obra/$obraId",
        data: {"titulo": titulo, "descripcion": descripcion,"estdo": "PENDIENTE"}
      );

      //Verificación de la respuesta
      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      //Capturamos los errores de la consulta y
      //devolvemos falso en casi de error
      print("❌ Error al crear la incidencia en el servidor: $e");
      return false;
    }
  }

  //Método PATCH: Cambiamos el estado de la incidencia.
  Future<bool> resolverIncidencia(int id) async {
    try {
      //Enviamos el endpoint, que hace que el estdo pase de PENDIENTE a RESUELTA
      final response = await _dio.patch("/incidencias/$id/estado");

      //Verificación de la respuesta
      return response.statusCode == 200;
    } catch (e) {
      //Capturamos los errores de la consulta y
      //devolvemos falso en casi de error
      print("Error al cambiar el estado de la incidencia: $e");
      return false;    }
  }

  //Método GET: Obtiene la lista de las incidencias pendientes de una obra.
  Future<List<Incidencia>> listarIncidenciasPendientes(int obraId) async {
    try {
      //Envíamos el endpoint, añadiendo el identificador de la obra
      final response = await _dio.get("/incidencias/obra/$obraId/pendientes");

      //Verificación de la respuesta
      if(response.statusCode == 200){

        List data = response.data;
        //Mapeamos los datos en nuestro modelo Incidencia
        return data.map((json) => Incidencia.fromJson(json)).toList();
      }
    } catch (e) {
      //En caso de error, capturamos los fallos
      print("Error cargando las incidencias pendientes de la obra $obraId: $e");
    }
    //En caso de error devolvemos una lista vacía
    return [];
  }

  //Método GET: Obtiene la lista de las incidencias resueltas de una obra.
  Future<List<Incidencia>> listarIncidenciasResueltas(int obraId) async {
    try {
      //Envíamos el endpoint, añadiendo el identificador de la obra
      final response = await _dio.get("/incidencias/obra/$obraId/resueltas");

      //Verificación de la respuesta
      if(response.statusCode == 200){

        List data = response.data;
        //Mapeamos los datos en nuestro modelo Incidencia
        return data.map((json) => Incidencia.fromJson(json)).toList();
      }
    } catch (e) {
      //En caso de error, capturamos los fallos
      print("Error cargando las incidencias resueltas de la obra $obraId: $e");
    }
    //En caso de error devolvemos una lista vacía
    return [];
  }
}