/// Entidad Paciente
/// Representa un paciente en el dominio de la aplicación
class Paciente {
  final String pacDni;
  final String pacNombre;
  final String pacApellidoPaterno;
  final String pacApellidoMaterno;
  final String? pacDireccion;
  final String? pacTelefono;
  final String? nombreCompleto;

  Paciente({
    required this.pacDni,
    required this.pacNombre,
    required this.pacApellidoPaterno,
    required this.pacApellidoMaterno,
    this.pacDireccion,
    this.pacTelefono,
    this.nombreCompleto,
  });

  /// Obtiene el nombre completo del paciente
  String get fullName => 
      nombreCompleto ?? '$pacNombre $pacApellidoPaterno $pacApellidoMaterno';
  
  /// Obtiene el nombre con DNI para mostrar en dropdowns
  String get displayName => '$pacDni - $fullName';
}
