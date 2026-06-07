import 'package:constructora_tfg/config/constants.dart';
import 'package:dio/dio.dart';
import '../models/empleado.dart';

//Servicio encargado de la gestión de los empleados.
class EmpleadoService {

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

  //Método GET: Lista todos los empleados según la empresa
  Future<List<Empleado>> listarPorEmpresa(int empresaId) async {
    try {
      //Enviamos el endpoint añadiendo el identificador de la empresa
      final response = await _dio.get("/empresas/$empresaId/empleados");

      //Verificación de la respuesta
      if(response.statusCode == 200){

        List<dynamic> data = response.data;
        //Mapeamos la respuesta en nuestro modelo Empleado
        return data.map((json) => Empleado.fromJson(json)).toList();
      }
    } catch (e) {
      //En caso de error, capturamos los fallos
      print("Error cargando los empleados de la empresa $empresaId: $e");
    }
    
    //En caso de error devolvemos una lista vacía
    return [];
  }
}
