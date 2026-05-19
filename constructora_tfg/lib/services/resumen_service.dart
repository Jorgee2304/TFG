import 'package:constructora_tfg/config/constants.dart';
import 'package:dio/dio.dart';
import '../models/resumen.dart';

class ResumenService {
  final Dio _dio = Dio(BaseOptions(baseUrl: Constants.apiBaseUrl));

  Future<ResumenObra?> obtenerResumen(int id) async {
    try {
      final response = await _dio.get("/obra/$id/resumen",); // Ajusta esta ruta a tu Java
      if (response.statusCode == 200) {
        return ResumenObra.fromJson(response.data);
      }
    } catch (e) {
      print("Error en Service: $e");
    }
    return null;
  }
}
