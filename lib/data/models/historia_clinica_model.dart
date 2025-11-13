import 'package:front_hc/domain/entities/historia_clinica.dart';
import 'package:front_hc/core/utils/date_formatter.dart';

/// Modelo de datos para Historia Clínica
/// Maneja la serialización/deserialización desde/hacia JSON
class HistoriaClinicaModel extends HistoriaClinica {
  HistoriaClinicaModel({
    super.histId,
    required super.pacDni,
    required super.medCmp,
    required super.histFechaAtencion,
    required super.histDiagnostico,
    required super.histAnalisis,
    required super.histTratamiento,
    super.pacNombreCompleto,
    super.pacTelefono,
    super.pacDireccion,
    super.medNombreCompleto,
    super.medEspecialidad,
    super.createdAt,
    super.updatedAt,
  });

  /// Crea un HistoriaClinicaModel desde JSON
  factory HistoriaClinicaModel.fromJson(Map<String, dynamic> json) {
    return HistoriaClinicaModel(
      histId: json['histId'] as int?,
      pacDni: json['pacDni'] as String,
      medCmp: json['medCmp'] as String,
      histFechaAtencion: json['histFechaAtencion'] != null
          ? DateFormatter.parseFromApi(json['histFechaAtencion'] as String)
          : DateTime.now(),
      histDiagnostico: json['histDiagnostico'] as String,
      histAnalisis: json['histAnalisis'] as String,
      histTratamiento: json['histTratamiento'] as String,
      pacNombreCompleto: json['pacNombreCompleto'] as String?,
      pacTelefono: json['pacTelefono'] as String?,
      pacDireccion: json['pacDireccion'] as String?,
      medNombreCompleto: json['medNombreCompleto'] as String?,
      medEspecialidad: json['medEspecialidad'] as String?,
      createdAt: json['createdAt'] != null
          ? DateFormatter.parseFromApi(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateFormatter.parseFromApi(json['updatedAt'] as String)
          : null,
    );
  }

  /// Convierte el HistoriaClinicaModel a JSON
  Map<String, dynamic> toJson() {
    return {
      if (histId != null) 'histId': histId,
      'pacDni': pacDni,
      'medCmp': medCmp,
      'histFechaAtencion': DateFormatter.formatForApi(histFechaAtencion),
      'histDiagnostico': histDiagnostico,
      'histAnalisis': histAnalisis,
      'histTratamiento': histTratamiento,
    };
  }

  /// Convierte de entidad a modelo
  factory HistoriaClinicaModel.fromEntity(HistoriaClinica historia) {
    return HistoriaClinicaModel(
      histId: historia.histId,
      pacDni: historia.pacDni,
      medCmp: historia.medCmp,
      histFechaAtencion: historia.histFechaAtencion,
      histDiagnostico: historia.histDiagnostico,
      histAnalisis: historia.histAnalisis,
      histTratamiento: historia.histTratamiento,
      pacNombreCompleto: historia.pacNombreCompleto,
      pacTelefono: historia.pacTelefono,
      pacDireccion: historia.pacDireccion,
      medNombreCompleto: historia.medNombreCompleto,
      medEspecialidad: historia.medEspecialidad,
      createdAt: historia.createdAt,
      updatedAt: historia.updatedAt,
    );
  }
}
