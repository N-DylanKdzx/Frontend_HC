/// Entidad Historia Clínica
/// Representa una historia clínica en el dominio de la aplicación
class HistoriaClinica {
  final int? histId;
  final String pacDni;
  final String medCmp;
  final DateTime histFechaAtencion;
  final String histDiagnostico;
  final String histAnalisis;
  final String histTratamiento;
  
  // Información adicional del paciente
  final String? pacNombreCompleto;
  final String? pacTelefono;
  final String? pacDireccion;
  
  // Información adicional del médico
  final String? medNombreCompleto;
  final String? medEspecialidad;
  
  // Timestamps
  final DateTime? createdAt;
  final DateTime? updatedAt;

  HistoriaClinica({
    this.histId,
    required this.pacDni,
    required this.medCmp,
    required this.histFechaAtencion,
    required this.histDiagnostico,
    required this.histAnalisis,
    required this.histTratamiento,
    this.pacNombreCompleto,
    this.pacTelefono,
    this.pacDireccion,
    this.medNombreCompleto,
    this.medEspecialidad,
    this.createdAt,
    this.updatedAt,
  });

  /// Crea una copia de la historia clínica con los campos modificados
  HistoriaClinica copyWith({
    int? histId,
    String? pacDni,
    String? medCmp,
    DateTime? histFechaAtencion,
    String? histDiagnostico,
    String? histAnalisis,
    String? histTratamiento,
    String? pacNombreCompleto,
    String? pacTelefono,
    String? pacDireccion,
    String? medNombreCompleto,
    String? medEspecialidad,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HistoriaClinica(
      histId: histId ?? this.histId,
      pacDni: pacDni ?? this.pacDni,
      medCmp: medCmp ?? this.medCmp,
      histFechaAtencion: histFechaAtencion ?? this.histFechaAtencion,
      histDiagnostico: histDiagnostico ?? this.histDiagnostico,
      histAnalisis: histAnalisis ?? this.histAnalisis,
      histTratamiento: histTratamiento ?? this.histTratamiento,
      pacNombreCompleto: pacNombreCompleto ?? this.pacNombreCompleto,
      pacTelefono: pacTelefono ?? this.pacTelefono,
      pacDireccion: pacDireccion ?? this.pacDireccion,
      medNombreCompleto: medNombreCompleto ?? this.medNombreCompleto,
      medEspecialidad: medEspecialidad ?? this.medEspecialidad,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
