import 'package:flutter/foundation.dart';
import 'package:front_hc/domain/entities/historia_clinica.dart';
import 'package:front_hc/domain/entities/medico.dart';
import 'package:front_hc/domain/entities/paciente.dart';
import 'package:front_hc/domain/repositories/historia_clinica_repository.dart';

/// Provider para gestionar el estado de las historias clínicas
class HistoriaClinicaProvider with ChangeNotifier {
  final HistoriaClinicaRepository repository;

  HistoriaClinicaProvider({required this.repository});

  // Estado
  List<HistoriaClinica> _historias = [];
  List<Paciente> _pacientes = [];
  List<Medico> _medicos = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<HistoriaClinica> get historias => _historias;
  List<Paciente> get pacientes => _pacientes;
  List<Medico> get medicos => _medicos;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Carga todas las historias clínicas
  Future<void> loadHistorias() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _historias = await repository.getHistorias();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Carga todos los pacientes
  Future<void> loadPacientes() async {
    try {
      _pacientes = await repository.getPacientes();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Carga todos los médicos
  Future<void> loadMedicos() async {
    try {
      _medicos = await repository.getMedicos();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Crea una nueva historia clínica
  Future<bool> createHistoria(HistoriaClinica historia) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await repository.createHistoria(historia);
      await loadHistorias();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Actualiza una historia clínica existente
  Future<bool> updateHistoria(int id, HistoriaClinica historia) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await repository.updateHistoria(id, historia);
      await loadHistorias();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Elimina una historia clínica
  Future<bool> deleteHistoria(int id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await repository.deleteHistoria(id);
      await loadHistorias();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Limpia el error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
