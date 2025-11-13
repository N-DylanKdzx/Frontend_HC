import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:front_hc/core/constants/app_colors.dart';
import 'package:front_hc/core/utils/date_formatter.dart';
import 'package:front_hc/domain/entities/historia_clinica.dart';
import 'package:front_hc/presentation/providers/historia_clinica_provider.dart';

/// Pantalla de formulario para crear/editar historia clínica
class HistoriaFormScreen extends StatefulWidget {
  final HistoriaClinica? historia;

  const HistoriaFormScreen({super.key, this.historia});

  @override
  State<HistoriaFormScreen> createState() => _HistoriaFormScreenState();
}

class _HistoriaFormScreenState extends State<HistoriaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _diagnosticoController = TextEditingController();
  final _analisisController = TextEditingController();
  final _tratamientoController = TextEditingController();

  String? _selectedPacienteDni;
  String? _selectedMedicoCmp;
  DateTime _selectedDate = DateTime.now();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });

    if (widget.historia != null) {
      _diagnosticoController.text = widget.historia!.histDiagnostico;
      _analisisController.text = widget.historia!.histAnalisis;
      _tratamientoController.text = widget.historia!.histTratamiento;
      _selectedPacienteDni = widget.historia!.pacDni;
      _selectedMedicoCmp = widget.historia!.medCmp;
      _selectedDate = widget.historia!.histFechaAtencion;
    }
  }

  Future<void> _loadData() async {
    final provider = context.read<HistoriaClinicaProvider>();
    await Future.wait([
      provider.loadPacientes(),
      provider.loadMedicos(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.historia == null ? 'Nueva Historia' : 'Editar Historia'),
      ),
      body: Consumer<HistoriaClinicaProvider>(
        builder: (context, provider, child) {
          if (provider.pacientes.isEmpty || provider.medicos.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Selector de Paciente
                DropdownButtonFormField<String>(
                  value: _selectedPacienteDni,
                  decoration: InputDecoration(
                    labelText: 'Paciente',
                    prefixIcon: const Icon(Icons.person),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  dropdownColor: Colors.white,
                  isExpanded: true,
                  items: provider.pacientes.map((p) {
                    return DropdownMenuItem(
                      value: p.pacDni,
                      child: Text(
                        p.displayName,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() => _selectedPacienteDni = value),
                  validator: (value) => value == null ? 'Seleccione un paciente' : null,
                ),
                const SizedBox(height: 16),

                // Selector de Médico
                DropdownButtonFormField<String>(
                  value: _selectedMedicoCmp,
                  decoration: InputDecoration(
                    labelText: 'Médico',
                    prefixIcon: const Icon(Icons.medical_services),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  dropdownColor: Colors.white,
                  isExpanded: true,
                  items: provider.medicos.map((m) {
                    return DropdownMenuItem(
                      value: m.medCmp,
                      child: Text(
                        m.displayName,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() => _selectedMedicoCmp = value),
                  validator: (value) => value == null ? 'Seleccione un médico' : null,
                ),
                const SizedBox(height: 16),

                // Selector de Fecha
                InkWell(
                  onTap: _selectDate,
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Fecha de Atención',
                      prefixIcon: Icon(Icons.calendar_today),
                    ),
                    child: Text(DateFormatter.formatDateTime(_selectedDate)),
                  ),
                ),
                const SizedBox(height: 16),

                // Diagnóstico
                TextFormField(
                  controller: _diagnosticoController,
                  decoration: const InputDecoration(
                    labelText: 'Diagnóstico',
                    prefixIcon: Icon(Icons.assignment),
                    alignLabelWithHint: true,
                  ),
                  maxLines: 3,
                  validator: (value) => value?.isEmpty ?? true ? 'Ingrese el diagnóstico' : null,
                ),
                const SizedBox(height: 16),

                // Análisis
                TextFormField(
                  controller: _analisisController,
                  decoration: const InputDecoration(
                    labelText: 'Análisis',
                    prefixIcon: Icon(Icons.science),
                    alignLabelWithHint: true,
                  ),
                  maxLines: 3,
                  validator: (value) => value?.isEmpty ?? true ? 'Ingrese el análisis' : null,
                ),
                const SizedBox(height: 16),

                // Tratamiento
                TextFormField(
                  controller: _tratamientoController,
                  decoration: const InputDecoration(
                    labelText: 'Tratamiento',
                    prefixIcon: Icon(Icons.medication),
                    alignLabelWithHint: true,
                  ),
                  maxLines: 3,
                  validator: (value) => value?.isEmpty ?? true ? 'Ingrese el tratamiento' : null,
                ),
                const SizedBox(height: 32),

                // Botones
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _isLoading ? null : () => Navigator.pop(context),
                        child: const Text('Cancelar'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _guardar,
                        child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Text('Guardar'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      if (!mounted) return;
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDate),
      );

      if (time != null) {
        setState(() {
          _selectedDate = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedDate.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('La fecha de atención no puede ser futura'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    final historia = HistoriaClinica(
      histId: widget.historia?.histId,
      pacDni: _selectedPacienteDni!,
      medCmp: _selectedMedicoCmp!,
      histFechaAtencion: _selectedDate,
      histDiagnostico: _diagnosticoController.text,
      histAnalisis: _analisisController.text,
      histTratamiento: _tratamientoController.text,
    );

    final provider = context.read<HistoriaClinicaProvider>();
    final bool success;

    if (widget.historia == null) {
      success = await provider.createHistoria(historia);
    } else {
      success = await provider.updateHistoria(widget.historia!.histId!, historia);
    }

    setState(() => _isLoading = false);

    if (mounted) {
      if (success) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.historia == null ? 'Historia creada' : 'Historia actualizada'),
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

  @override
  void dispose() {
    _diagnosticoController.dispose();
    _analisisController.dispose();
    _tratamientoController.dispose();
    super.dispose();
  }
}
