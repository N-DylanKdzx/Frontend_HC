import 'package:front_hc/domain/entities/paciente.dart';

/// Modelo de datos para Paciente
/// Maneja la serialización/deserialización desde/hacia JSON
class PacienteModel extends Paciente {
  PacienteModel({
    required super.pacDni,
    required super.pacNombre,
    required super.pacApellidoPaterno,
    required super.pacApellidoMaterno,
    super.pacDireccion,
    super.pacTelefono,
    super.nombreCompleto,
  });

  /// Crea un PacienteModel desde JSON
  factory PacienteModel.fromJson(Map<String, dynamic> json) {
    return PacienteModel(
      pacDni: json['pacDni'] as String,
      pacNombre: json['pacNombre'] as String,
      pacApellidoPaterno: json['pacApellidoPaterno'] as String,
      pacApellidoMaterno: json['pacApellidoMaterno'] as String,
      pacDireccion: json['pacDireccion'] as String?,
      pacTelefono: json['pacTelefono'] as String?,
      nombreCompleto: json['nombreCompleto'] as String?,
    );
  }

  /// Convierte el PacienteModel a JSON
  Map<String, dynamic> toJson() {
    return {
      'pacDni': pacDni,
      'pacNombre': pacNombre,
      'pacApellidoPaterno': pacApellidoPaterno,
      'pacApellidoMaterno': pacApellidoMaterno,
      'pacDireccion': pacDireccion,
      'pacTelefono': pacTelefono,
    };
  }

  /// Convierte de entidad a modelo
  factory PacienteModel.fromEntity(Paciente paciente) {
    return PacienteModel(
      pacDni: paciente.pacDni,
      pacNombre: paciente.pacNombre,
      pacApellidoPaterno: paciente.pacApellidoPaterno,
      pacApellidoMaterno: paciente.pacApellidoMaterno,
      pacDireccion: paciente.pacDireccion,
      pacTelefono: paciente.pacTelefono,
      nombreCompleto: paciente.nombreCompleto,
    );
  }
}
