import 'package:constructora_tfg/config/constants.dart';
import 'package:dio/dio.dart';
import '../models/empleado.dart';

class EmpleadoService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: Constants.apiBaseUrl, 
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 13),
    ),
  );

  // --- LISTAR EMPLEADOS POR EMPRESA ---
  Future<List<Empleado>> listarPorEmpresa(int empresaId) async {
    try {
      // El endpoint que definimos en Java: /api/empresas/{id}/empleados
      final response = await _dio.get("/empresas/$empresaId/empleados");
      List<dynamic> data = response.data;
      return data.map((json) => Empleado.fromJson(json)).toList();
    } catch (e) {
      print("Error cargando personal de la empresa $empresaId: $e");
      return [];
    }
  }

  // --- CREAR EMPLEADO ASIGNADO A UNA EMPRESA ---
  Future<bool> crearEmpleado(Empleado empleado, int empresaId) async {
    try {
      // Usamos el endpoint: POST /api/empleados/empresa/{id}
      final response = await _dio.post(
        "/empleados/empresa/$empresaId",
        data: empleado.toJson(),
      );
      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      print("Error creando empleado: $e");
      return false;
    }
  }

  // --- ELIMINAR EMPLEADO ---
  Future<bool> eliminarEmpleado(int id) async {
    try {
      final response = await _dio.delete("/empleados/$id");
      return response.statusCode == 204 || response.statusCode == 200;
    } catch (e) {
      print("Error eliminando empleado: $e");
      return false;
    }
  }
}
