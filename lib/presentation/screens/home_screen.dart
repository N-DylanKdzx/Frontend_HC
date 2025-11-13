import 'package:flutter/material.dart';
import 'package:front_hc/core/constants/app_colors.dart';
import 'package:front_hc/presentation/screens/historia_list_screen.dart';

/// Pantalla principal de bienvenida
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Historias Clínicas'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icono principal
              Icon(
                Icons.medical_services_rounded,
                size: 120,
                color: AppColors.primary,
              ),
              const SizedBox(height: 32),
              
              // Título
              Text(
                'Bienvenido',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 16),
              
              // Descripción
              Text(
                'Sistema de gestión de historias clínicas',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              
              // Botón principal
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const HistoriaListScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.assignment, size: 24),
                label: const Text(
                  'Ver Historias Clínicas',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  elevation: 4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
