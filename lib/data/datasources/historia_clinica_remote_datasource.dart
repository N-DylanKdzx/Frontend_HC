import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:front_hc/core/constants/api_constants.dart';
import 'package:front_hc/data/models/historia_clinica_model.dart';
import 'package:front_hc/data/models/paciente_model.dart';
import 'package:front_hc/data/models/medico_model.dart';

/// Data source remoto para Historia Clínica
/// Maneja las peticiones HTTP al backend
class HistoriaClinicaRemoteDataSource {
  final http.Client client;

  HistoriaClinicaRemoteDataSource({required this.client});

  /// Obtiene todas las historias clínicas
  Future<List<HistoriaClinicaModel>> getHistorias() async {
    final response = await client.get(
      Uri.parse(ApiConstants.historias),
      headers: ApiConstants.headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(utf8.decode(response.bodyBytes));
      return jsonList.map((json) => HistoriaClinicaModel.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar historias clínicas: ${response.statusCode}');
    }
  }

  /// Obtiene una historia clínica por ID
  Future<HistoriaClinicaModel> getHistoriaById(int id) async {
    final response = await client.get(
      Uri.parse('${ApiConstants.historias}/$id'),
      headers: ApiConstants.headers,
    );

    if (response.statusCode == 200) {
      return HistoriaClinicaModel.fromJson(json.decode(utf8.decode(response.bodyBytes)));
    } else {
      throw Exception('Error al cargar historia clínica: ${response.statusCode}');
    }
  }

  /// Crea una nueva historia clínica
  Future<HistoriaClinicaModel> createHistoria(HistoriaClinicaModel historia) async {
    final response = await client.post(
      Uri.parse(ApiConstants.historias),
      headers: ApiConstants.headers,
      body: json.encode(historia.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return HistoriaClinicaModel.fromJson(json.decode(utf8.decode(response.bodyBytes)));
    } else {
      throw Exception('Error al crear historia clínica: ${response.statusCode}');
    }
  }

  /// Actualiza una historia clínica
  Future<HistoriaClinicaModel> updateHistoria(int id, HistoriaClinicaModel historia) async {
    final response = await client.put(
      Uri.parse('${ApiConstants.historias}/$id'),
      headers: ApiConstants.headers,
      body: json.encode(historia.toJson()),
    );

    if (response.statusCode == 200) {
      return HistoriaClinicaModel.fromJson(json.decode(utf8.decode(response.bodyBytes)));
    } else {
      throw Exception('Error al actualizar historia clínica: ${response.statusCode}');
    }
  }

  /// Elimina una historia clínica
  Future<void> deleteHistoria(int id) async {
    final response = await client.delete(
      Uri.parse('${ApiConstants.historias}/$id'),
      headers: ApiConstants.headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Error al eliminar historia clínica: ${response.statusCode}');
    }
  }

  /// Obtiene todos los pacientes
  Future<List<PacienteModel>> getPacientes() async {
    final response = await client.get(
      Uri.parse(ApiConstants.pacientes),
      headers: ApiConstants.headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(utf8.decode(response.bodyBytes));
      return jsonList.map((json) => PacienteModel.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar pacientes: ${response.statusCode}');
    }
  }

  /// Obtiene todos los médicos
  Future<List<MedicoModel>> getMedicos() async {
    final response = await client.get(
      Uri.parse(ApiConstants.medicos),
      headers: ApiConstants.headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(utf8.decode(response.bodyBytes));
      return jsonList.map((json) => MedicoModel.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar médicos: ${response.statusCode}');
    }
  }
}
