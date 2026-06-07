import 'package:constructora_tfg/config/constants.dart';
import 'package:dio/dio.dart';
import '../models/documento.dart';

//Clase dedicada a la gestión de Documentos
class DocumentoService {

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

  //Método GET: Lista los documentos según la obra determinada.
  Future<List<Documento>> listarPorObra(int obraId) async {
    try {
      //Enviamos el endpoint, añadiendo el identificador de la obra
      final response = await _dio.get("/documentos/listarPorObra/$obraId");

      //Verificación de la respuesta
      if (response.statusCode == 200) {

        List data = response.data;
        //Mapeamos los datos al modelo Documento
        return data.map((json) => Documento.fromJson(json)).toList();
      }
    } catch (e) {
      //En caso de error, capturamos los fallos
      print("Error cargando los documentos de la obra $obraId: $e");
    }
    
    //En caso de error devolvemos una lista vacía
    return [];
  }

  //Métodod POST: Añadimos en la Base de Datos los datos del nuevo documento
  Future<bool> guardarDocumento({required int obraId,required String nombre,
    required String tipo,required String url,}) async {
    try {
      //Enviamos los datos en forma de Map que Dio serializa en un JSON.
      final response = await _dio.post("/documentos/guardar",
        data: {"obraId": obraId, "nombre": nombre, "tipo": tipo, "url": url},
      );

      //Verificación de la respuesta
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      //Capturamos los errores de la consulta y
      //devolvemos falso en caso de error
      print("Error al crear el documento: $e");
      return false;
    }
  }

  //Método DELETE: Elimina un documento de una obra específica
  Future<bool> borrarDocumento(int docuemntoId) async {
    try{
      //Enviamos el DELETE al servidor, pasandole
      //el identificador del documento que queremos eliminar
      final response = await _dio.delete("/documentos/$docuemntoId");

     //Verificación de la respuesta
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      //Capturamos los errores de la consulta y
      //devolvemos falso en casi de error
      print("Error al eliminar el documento $docuemntoId: $e");
      return false;
    }
  }
}
