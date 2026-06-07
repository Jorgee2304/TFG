import 'package:constructora_tfg/config/constants.dart';
import 'package:constructora_tfg/models/obra.dart';
import 'package:dio/dio.dart';

//Clase de servicio dedicada a la conexion
//entre la lógica y las operaciones del CRUD
class ObraService {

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

  //Método GET: Lista todas las obras registradas en la BD.
  Future<List<Obra>> listarObras() async {
    try {
      //Enviamos el endpoint creado en el servicio del servidor
      final response = await _dio.get("/obra");

      //Verificación de la respuesta
      if (response.statusCode == 200) {

        List<dynamic> data = response.data;
        //Mapeamos los datos, en el modelo Obra
        return data.map((json) => Obra.fromJson(json)).toList();
      }
    } catch (e) {
      //En caso de error, capturamos los fallos
      print("Error cargando obras: $e");
    }
    
    //En caso de error devolvemos una lista vacía
    return [];
  }

  //Método GET: Lista las obras según el identificador del cliente.
  Future<List<Obra>> listarObrasPorCliente(int clienteId) async {
    try {
      //Enviamos el endpoint, insertando la variable en la ruta
      final response = await _dio.get("/obra/cliente/$clienteId");

      //Verficación de la respuesta
      if (response.statusCode == 200) {

        List<dynamic> data = response.data;
        //Mapeamos los datos en el modelo Obra
        return data.map((json) => Obra.fromJson(json)).toList();
      }
    } catch (e) {
      //En caso de error, capturamos los fallos
      print("Error cargando las obras del cliente $clienteId: $e");
    }
    //En caso de error devolvemos una lista vacía
    return [];
  }

  //Método POST: Registra una nueva obra. 
  Future<bool> crearObra(Map<String, dynamic> datosObra) async {
    try {
      //Enviamos el POST al endpoint con el cuerpo de la obra
      final response = await _dio.post("/obra", data: datosObra);

      //Verificación de la respuesta
      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      //Capturamos los errores de la consulta y
      //devolvemos falso en caso de error
      print("Error al crear la obra: $e");
      return false;
    }
  }

  //Método DELETE: Elimina una obra.
  Future<bool> eliminarObra(int idObra) async {
    try {
      //Enviamos el DELETE al servidor, pasandole
      //el identificador de la obra que queremos eliminar
      final response = await _dio.delete("/obra/$idObra");

      //Verificación de la respuesta
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      //Capturamos los errores de la consulta y
      //devolvemos falso en casi de error
      print("Error al eliminar la obra $idObra: $e");
      return false;
    }
  }

  //Método PUT: Vincula una obra con un administrador
  Future<bool> vincularObraUsusario(int idObra, int idAdmin) async {
    try {
      //Envíamos el PUT, pasando el identificador de la obra 
      //y el identificador del administrador      
      final response = await _dio.put("/obra/$idObra/vincular/$idAdmin");

      //Verificación de la respuesta      
      return response.statusCode == 200;
    } catch (e) {
      //Capturamos los errores de la consulta y
      //devolvemos falso en casi de error
      print("Error al eliminar la obra: $e");
      return false;
    }
  }
}
