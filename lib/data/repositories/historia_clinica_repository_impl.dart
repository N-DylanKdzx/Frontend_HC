import 'package:front_hc/data/datasources/historia_clinica_remote_datasource.dart';
import 'package:front_hc/data/models/historia_clinica_model.dart';
import 'package:front_hc/domain/entities/historia_clinica.dart';
import 'package:front_hc/domain/entities/medico.dart';
import 'package:front_hc/domain/entities/paciente.dart';
import 'package:front_hc/domain/repositories/historia_clinica_repository.dart';

/// Implementación del repositorio de Historia Clínica
class HistoriaClinicaRepositoryImpl implements HistoriaClinicaRepository {
  final HistoriaClinicaRemoteDataSource remoteDataSource;

  HistoriaClinicaRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<HistoriaClinica>> getHistorias() async {
    try {
      return await remoteDataSource.getHistorias();
    } catch (e) {
      throw Exception('Error al obtener historias: $e');
    }
  }

  @override
  Future<HistoriaClinica> getHistoriaById(int id) async {
    try {
      return await remoteDataSource.getHistoriaById(id);
    } catch (e) {
      throw Exception('Error al obtener historia: $e');
    }
  }

  @override
  Future<HistoriaClinica> createHistoria(HistoriaClinica historia) async {
    try {
      final model = HistoriaClinicaModel.fromEntity(historia);
      return await remoteDataSource.createHistoria(model);
    } catch (e) {
      throw Exception('Error al crear historia: $e');
    }
  }

  @override
  Future<HistoriaClinica> updateHistoria(int id, HistoriaClinica historia) async {
    try {
      final model = HistoriaClinicaModel.fromEntity(historia);
      return await remoteDataSource.updateHistoria(id, model);
    } catch (e) {
      throw Exception('Error al actualizar historia: $e');
    }
  }

  @override
  Future<void> deleteHistoria(int id) async {
    try {
      await remoteDataSource.deleteHistoria(id);
    } catch (e) {
      throw Exception('Error al eliminar historia: $e');
    }
  }

  @override
  Future<List<Paciente>> getPacientes() async {
    try {
      return await remoteDataSource.getPacientes();
    } catch (e) {
      throw Exception('Error al obtener pacientes: $e');
    }
  }

  @override
  Future<List<Medico>> getMedicos() async {
    try {
      return await remoteDataSource.getMedicos();
    } catch (e) {
      throw Exception('Error al obtener médicos: $e');
    }
  }
}
