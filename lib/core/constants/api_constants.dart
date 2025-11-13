/// Constantes de la API
/// Define las URLs base y endpoints del backend
class ApiConstants {
  // URL base del backend (cambiar según el entorno)
  static const String baseUrl = 'http://localhost:8080/api';
  
  // Endpoints de Historias Clínicas
  static const String historias = '$baseUrl/historias';
  
  // Endpoints de Pacientes
  static const String pacientes = '$baseUrl/pacientes';
  
  // Endpoints de Médicos
  static const String medicos = '$baseUrl/medicos';
  
  // Headers comunes
  static const Map<String, String> headers = {
    'Content-Type': 'application/json; charset=UTF-8',
    'Accept': 'application/json',
  };
}
