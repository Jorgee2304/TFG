import 'package:constructora_tfg/config/constants.dart';
import 'package:constructora_tfg/models/obra.dart';
import 'package:dio/dio.dart';

class ObraService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: Constants.apiBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 13),
    ),
  );

  //Método para listar todas las obras
  Future<List<Obra>> listarObras() async {
    try {
      final response = await _dio.get("/obra");
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Obra.fromJson(json)).toList();
      }
    } catch (e) {
      print("Error cargando obras: $e");
    }
    return [];
  }

  //Método para listar las obras por Id del cliente
  Future<List<Obra>> listarObrasPorCliente(int clienteId) async {
    try {
      final response = await _dio.get("/obra/cliente/$clienteId");
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Obra.fromJson(json)).toList();
      }
    } catch (e) {
      print("Error cargando obras: $e");
    }
    return [];
  }

  //Método para poder crear una nueva obra
  Future<bool> crearObra(Map<String, dynamic> datosObra) async {
    try {
      // Enviamos el POST al endpoint que creamos en Java
      final response = await _dio.post("/obra", data: datosObra);

      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      print("❌ Error al crear la obra: $e");
      return false;
    }
  }

  //Método para poder eliminar una obra
  Future<bool> eliminarObra(int idObra) async {
    try {
      final response = await _dio.delete("/obra/$idObra");
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      return false;
    }
  }

  // 3. Vincular obra a la Empresa
  // Esto enviará un PUT o POST para actualizar el cliente_id de la obra
  Future<bool> vincularObra(int idObra, int idAdmin) async {
    try {
      // Mandamos el ID del admin al servidor para que actualice la obra
      final response = await _dio.post("/obra/$idObra/asignar-empresa/$idAdmin");
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // 4. Vincular obra al Admin logueado
  // Esto enviará un PUT o POST para actualizar el cliente_id de la obra
  Future<bool> vincularObraUsusario(int idObra, int idAdmin) async {
    try {
      // Mandamos el ID del admin al servidor para que actualice la obra
      final response = await _dio.put("/obra/$idObra/vincular/$idAdmin");
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
