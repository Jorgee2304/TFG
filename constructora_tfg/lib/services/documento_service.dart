import 'dart:io';
import 'package:dio/dio.dart';
import '../models/documento.dart';

class DocumentoService {
  static const String serverUrl = "http://localhost:8080/api/documentos";

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: serverUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 13),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  // 📄 Listar documentos de una obra
  Future<List<Documento>> listarPorObra(int obraId) async {
    try {
      final response = await _dio.get("/listarPorObra/$obraId");
      print("mensaje recibido");

      if (response.statusCode == 200) {
        List data = response.data;
        return data.map((json) => Documento.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print("Error al listar: $e");
      return [];
    }
  }

  // En documento_service.dart
  Future<bool> subirArchivo(File file, int obraId, String tipo) async {
    try {
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(file.path),
        "obraId": obraId,
        "tipo": tipo, // 🚩 Mandamos el tipo (PLANO, CONTRATO, etc.)
      });

      final response = await _dio.post("/upload", data: formData);
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // 🗑️ Borrar documento
  Future<bool> eliminarDocumento(int id) async {
    try {
      final response = await _dio.delete("/$id");
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      print("Error al eliminar: $e");
      return false;
    }
  }
}
