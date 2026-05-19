import 'package:constructora_tfg/config/constants.dart';
import 'package:dio/dio.dart';
import '../models/empresa.dart';

class EmpresaService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: Constants.apiBaseUrl, 
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 13),
    ),
  );

  // --- LISTAR EMPRESAS POR OBRA ---
  // Este es el método que usará tu pantalla de "Personal" para mostrar las subcontratas
  Future<List<Empresa>> listarPorObra(int obraId) async {
    try {
      // Usamos el endpoint que configuramos en IntelliJ: /api/obras/{id}/personal
      final response = await _dio.get("/obra/$obraId/personal");
      
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        // Transformamos el JSON en una lista de objetos Empresa
        // Recuerda que cada empresa ya traerá sus empleados dentro
        return data.map((json) => Empresa.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print("Error cargando empresas de la obra $obraId: $e");
      return [];
    }
  }

  // --- LISTADO GLOBAL (Opcional, para el CRUD general) ---
  Future<List<Empresa>> listarTodas() async {
    try {
      final response = await _dio.get("/empresas");
      List<dynamic> data = response.data;
      return data.map((json) => Empresa.fromJson(json)).toList();
    } catch (e) {
      print("Error al listar todas las empresas: $e");
      return [];
    }
  }
}