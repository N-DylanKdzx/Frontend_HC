import 'package:front_hc/domain/entities/medico.dart';

/// Modelo de datos para Medico
/// Maneja la serialización/deserialización desde/hacia JSON
class MedicoModel extends Medico {
  MedicoModel({
    required super.medCmp,
    required super.medNombre,
    required super.medApellidos,
    required super.espeNombre,
    super.nombreCompleto,
  });

  /// Crea un MedicoModel desde JSON
  factory MedicoModel.fromJson(Map<String, dynamic> json) {
    return MedicoModel(
      medCmp: json['medCmp'] as String,
      medNombre: json['medNombre'] as String,
      medApellidos: json['medApellidos'] as String,
      espeNombre: json['espeNombre'] as String,
      nombreCompleto: json['nombreCompleto'] as String?,
    );
  }

  /// Convierte el MedicoModel a JSON
  Map<String, dynamic> toJson() {
    return {
      'medCmp': medCmp,
      'medNombre': medNombre,
      'medApellidos': medApellidos,
      'espeNombre': espeNombre,
    };
  }

  /// Convierte de entidad a modelo
  factory MedicoModel.fromEntity(Medico medico) {
    return MedicoModel(
      medCmp: medico.medCmp,
      medNombre: medico.medNombre,
      medApellidos: medico.medApellidos,
      espeNombre: medico.espeNombre,
      nombreCompleto: medico.nombreCompleto,
    );
  }
}
