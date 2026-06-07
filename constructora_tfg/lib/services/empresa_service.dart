import 'package:constructora_tfg/config/constants.dart';
import 'package:dio/dio.dart';
import '../models/empresa.dart';

//Servicio dedicado a la gestión de las empresas
class EmpresaService {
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

  //Métod GET: Mostramos las empresas de cada obra.
  Future<List<Empresa>> listarPorObra(int obraId) async {
    try {
      //Usamos el endpoint pasandole el identificador de la obra.
      final response = await _dio.get("/obra/$obraId/personal");
      
      //Verificación de la respuesta
      if (response.statusCode == 200) {

        List<dynamic> data = response.data;
        // Transformamos el JSON en una lista de objetos Empresa
        return data.map((json) => Empresa.fromJson(json)).toList();
      }
    } catch (e) {
      //En caso de error, capturamos los fallos
      print("Error cargando las empresas de la obra $obraId: $e");
    }
    
    //En caso de error devolvemos una lista vacía
    return [];
  }
}