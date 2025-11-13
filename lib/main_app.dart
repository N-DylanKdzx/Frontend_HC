import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'package:front_hc/core/theme/app_theme.dart';
import 'package:front_hc/data/datasources/historia_clinica_remote_datasource.dart';
import 'package:front_hc/data/repositories/historia_clinica_repository_impl.dart';
import 'package:front_hc/presentation/providers/historia_clinica_provider.dart';
import 'package:front_hc/presentation/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Configuración de dependencias
    final dataSource = HistoriaClinicaRemoteDataSource(
      client: http.Client(),
    );
    final repository = HistoriaClinicaRepositoryImpl(
      remoteDataSource: dataSource,
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => HistoriaClinicaProvider(repository: repository),
        ),
      ],
      child: MaterialApp(
        title: 'Historias Clínicas',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
