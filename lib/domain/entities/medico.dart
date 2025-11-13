/// Entidad Medico
/// Representa un médico en el dominio de la aplicación
class Medico {
  final String medCmp;
  final String medNombre;
  final String medApellidos;
  final String espeNombre;
  final String? nombreCompleto;

  Medico({
    required this.medCmp,
    required this.medNombre,
    required this.medApellidos,
    required this.espeNombre,
    this.nombreCompleto,
  });

  /// Obtiene el nombre completo del médico
  String get fullName => nombreCompleto ?? '$medNombre $medApellidos';
  
  /// Obtiene el nombre con CMP y especialidad para mostrar en dropdowns
  String get displayName => '$medCmp - $fullName - $espeNombre';
}
