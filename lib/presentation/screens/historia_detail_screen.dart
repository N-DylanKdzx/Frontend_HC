import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:front_hc/core/constants/app_colors.dart';
import 'package:front_hc/core/utils/date_formatter.dart';
import 'package:front_hc/domain/entities/historia_clinica.dart';
import 'package:front_hc/presentation/providers/historia_clinica_provider.dart';
import 'package:front_hc/presentation/screens/historia_form_screen.dart';

/// Pantalla de detalles de historia clínica
class HistoriaDetailScreen extends StatelessWidget {
  final HistoriaClinica historia;

  const HistoriaDetailScreen({super.key, required this.historia});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HistoriaClinicaProvider>();

    // Buscar datos relacionados
    final paciente = provider.pacientes.firstWhere(
      (p) => p.pacDni == historia.pacDni,
      orElse: () => throw Exception('Paciente no encontrado'),
    );
    final medico = provider.medicos.firstWhere(
      (m) => m.medCmp == historia.medCmp,
      orElse: () => throw Exception('Médico no encontrado'),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles de Historia'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Editar',
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HistoriaFormScreen(historia: historia),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: 'Eliminar',
            onPressed: () => _confirmarEliminar(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tarjeta de información básica
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Información General',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const Divider(height: 24),
                    _DetailRow(
                      icon: Icons.tag,
                      label: 'ID Historia',
                      value: '#${historia.histId}',
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.calendar_today,
                      label: 'Fecha Atención',
                      value: DateFormatter.formatDateTime(historia.histFechaAtencion),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Tarjeta de paciente
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Paciente',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const Divider(height: 24),
                    _DetailRow(
                      icon: Icons.person,
                      label: 'Nombre',
                      value: paciente.displayName,
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.badge,
                      label: 'DNI',
                      value: paciente.pacDni,
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.phone,
                      label: 'Teléfono',
                      value: paciente.pacTelefono ?? 'No registrado',
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.home,
                      label: 'Dirección',
                      value: paciente.pacDireccion ?? 'No registrada',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Tarjeta de médico
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Médico',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const Divider(height: 24),
                    _DetailRow(
                      icon: Icons.medical_services,
                      label: 'Nombre',
                      value: medico.displayName,
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.card_membership,
                      label: 'CMP',
                      value: medico.medCmp,
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.work,
                      label: 'Especialidad',
                      value: medico.espeNombre,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Tarjeta de diagnóstico
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.assignment, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Diagnóstico',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      historia.histDiagnostico,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Tarjeta de análisis
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.science, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Análisis',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      historia.histAnalisis,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Tarjeta de tratamiento
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.medication, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Tratamiento',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      historia.histTratamiento,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmarEliminar(BuildContext context) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: const Text('¿Está seguro de eliminar esta historia clínica?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmar == true && context.mounted) {
      final provider = context.read<HistoriaClinicaProvider>();
      final success = await provider.deleteHistoria(historia.histId!);

      if (context.mounted) {
        if (success) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Historia eliminada'),
              backgroundColor: AppColors.success,
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${provider.error}'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    }
  }
}

/// Widget para mostrar fila de detalle con icono
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.textSecondary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
