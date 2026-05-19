import 'package:constructora_tfg/config/constants.dart';
import 'package:constructora_tfg/models/incidencia.dart';
import 'package:dio/dio.dart';

class IncidenciaService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: Constants.apiBaseUrl, 
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 13),
    ),
  );

  // Obtener incidencias de una obra
  Future<List<Incidencia>> listarPorObra(int obraId) async {
    try {
      final response = await _dio.get("/incidencias/obra/$obraId");
      List<dynamic> data = response.data;
      return data.map((i) => Incidencia.fromJson(i)).toList();
    } catch (e) {
      return [];
    }
  }

  // Crear una nueva
  Future<bool> crearIncidencia(String titulo, String desc, int obraId) async {
    try {
      await _dio.post(Constants.apiBaseUrl, data: {
        "titulo": titulo,
        "descripcion": desc,
        "obra": {"id": obraId}
      });
      return true;
    } catch (e) {
      return false;
    }
  }


}