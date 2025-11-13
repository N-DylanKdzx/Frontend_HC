import 'package:front_hc/domain/entities/historia_clinica.dart';
import 'package:front_hc/domain/entities/paciente.dart';
import 'package:front_hc/domain/entities/medico.dart';

/// Repository interface para Historia Clínica
/// Define el contrato que debe implementar el repository
abstract class HistoriaClinicaRepository {
  /// Obtiene todas las historias clínicas
  Future<List<HistoriaClinica>> getHistorias();
  
  /// Obtiene una historia clínica por ID
  Future<HistoriaClinica> getHistoriaById(int id);
  
  /// Crea una nueva historia clínica
  Future<HistoriaClinica> createHistoria(HistoriaClinica historia);
  
  /// Actualiza una historia clínica existente
  Future<HistoriaClinica> updateHistoria(int id, HistoriaClinica historia);
  
  /// Elimina una historia clínica
  Future<void> deleteHistoria(int id);
  
  /// Obtiene todos los pacientes
  Future<List<Paciente>> getPacientes();
  
  /// Obtiene todos los médicos
  Future<List<Medico>> getMedicos();
}
