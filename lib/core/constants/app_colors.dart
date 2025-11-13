import 'package:flutter/material.dart';

/// Colores de la aplicación
/// Paleta inspirada en diseño médico moderno - Celeste profesional
class AppColors {
  // Color primario - Celeste médico
  static const Color primary = Color(0xFF0EA5E9);
  static const Color primaryLight = Color(0xFF38BDF8);
  static const Color primaryDark = Color(0xFF0284C7);
  static const Color accent = Color(0xFF06B6D4);
  
  // Colores de fondo
  static const Color background = Color(0xFFF8FAFC);
  static const Color cardBackground = Colors.white;
  
  // Colores de texto
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textHint = Color(0xFF94A3B8);
  
  // Colores de estado
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
  
  // Colores de borde
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderDark = Color(0xFFCBD5E1);
  
  // Colores para categorías médicas
  static const Color cardiology = Color(0xFFEC4899);
  static const Color neurology = Color(0xFF8B5CF6);
  static const Color pediatrics = Color(0xFFF59E0B);
  static const Color surgery = Color(0xFF06B6D4);
  
  // Sombras
  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 12,
      offset: const Offset(0, 2),
    ),
  ];
  
  static List<BoxShadow> buttonShadow = [
    BoxShadow(
      color: primary.withOpacity(0.25),
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ];
}
