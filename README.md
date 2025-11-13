# Frontend HC - Sistema de Historias Clínicas

## 🏥 Descripción
Aplicación web desarrollada con Flutter para la gestión de historias clínicas, permitiendo administrar pacientes, médicos y sus registros médicos.

## 🚀 Tecnologías
- **Flutter 3.35.5**
- **Dart 3.9.2**
- **Material Design 3**
- **Provider** (gestión de estado)
- **HTTP** (consumo de APIs REST)

## 📋 Características
- ✅ Arquitectura Clean (domain/data/presentation)
- ✅ Material Design 3 con tema personalizado
- ✅ Diseño responsive con Expanded y Flexible
- ✅ Widgets personalizados reutilizables
- ✅ Consumo de APIs REST con manejo de errores
- ✅ CRUD completo para Historias Clínicas
- ✅ Gestión de estado con Provider
- ✅ Validaciones de formularios
- ✅ Date/Time pickers para fechas
- ✅ Dropdowns dinámicos para pacientes y médicos
- ✅ SnackBars y Dialogs para feedback

## 🔧 Instalación

### Prerrequisitos
- Flutter SDK 3.35.5 o superior
- Dart 3.9.2 o superior
- Backend corriendo en `http://localhost:8080`

### Pasos
```bash
# Clonar el repositorio
git clone https://github.com/N-DylanKdzx/Frontend_HC.git

# Navegar al directorio
cd Frontend_HC

# Instalar dependencias
flutter pub get

# Ejecutar en Chrome
flutter run -d chrome

# O ejecutar en dispositivo/emulador
flutter run
```

## 🏗️ Arquitectura Clean

```
lib/
├── core/
│   ├── constants/       # Colores, API URLs, estilos
│   └── theme/           # Tema Material Design 3
├── domain/              # ← CAPA DE DOMINIO
│   ├── entities/       # Entidades puras (sin dependencias)
│   └── repositories/   # Interfaces abstractas
├── data/               # ← CAPA DE DATOS
│   ├── models/         # Modelos que extienden entidades
│   ├── datasources/    # Fuentes de datos (HTTP)
│   └── repositories/   # Implementaciones de repositorios
└── presentation/       # ← CAPA DE PRESENTACIÓN
    ├── providers/      # Gestión de estado con Provider
    └── screens/        # Pantallas de la UI (7 pantallas)
```

## 📱 Pantallas

### 1. Dashboard (`/`)
- Estadísticas generales
- Historias recientes
- Accesos rápidos

### 2. Lista de Historias Clínicas (`/historias`)
- Vista de tarjetas con información resumida
- Navegación a detalle
- Botones de editar y eliminar

### 3. Detalle de Historia (`/historia-detail/:id`)
- Información completa de la historia
- Datos del paciente y médico asociados
- Botón para editar

### 4. Formulario de Historia (`/historia-form`)
- Crear nueva historia
- Editar historia existente
- Dropdowns para paciente y médico
- Date/Time pickers
- Validaciones

### 5. Lista de Pacientes (`/pacientes`)
- Tarjetas con información de pacientes
- Datos precargados del backend

### 6. Lista de Médicos (`/medicos`)
- Tarjetas con información de médicos
- Especialidades con colores distintivos

### 7. Perfil (implementación futura)

## 🎨 Material Design 3

### Paleta de Colores
```dart
Primary: #0EA5E9     // Celeste médico
Primary Light: #7DD3FC
Accent: #06B6D4
Background: #F0F9FF
Card Background: #FFFFFF
Success: #10B981
Warning: #F59E0B
Error: #EF4444
```

### Componentes Material
- AppBar con elevación y sombra
- Cards con bordes redondeados
- Botones elevados y outlined
- TextFields con decoración consistente
- BottomNavigationBar con iconos Material
- CircularProgressIndicator
- SnackBar y AlertDialog

## 🔗 Consumo de APIs

### Endpoints Consumidos
```dart
// Historias Clínicas
GET    /api/historias           → Listar todas
GET    /api/historias/{id}      → Obtener por ID
POST   /api/historias           → Crear nueva
PUT    /api/historias/{id}      → Actualizar
DELETE /api/historias/{id}      → Eliminar

// Pacientes
GET    /api/pacientes           → Listar todos

// Médicos
GET    /api/medicos             → Listar todos
```

### Manejo de Estados
```dart
// Loading
if (provider.isLoading) {
  return CircularProgressIndicator();
}

// Error
if (provider.error != null) {
  return Text('Error: ${provider.error}');
}

// Success
return ListView.builder(...);
```

## 🎯 Widgets Personalizados

### `_DetailRow`
Widget reutilizable para mostrar información con ícono (usado 11 veces)

### `_buildStatCard`
Tarjetas de estadísticas con gradientes en el dashboard

### `_buildActionCard`
Botones de acción rápida con navegación

### `_buildMedicoCard` / `_buildPacienteCard`
Tarjetas personalizadas para listas de médicos y pacientes

### `_buildInfoRow`
Fila de información con ícono (usado en múltiples pantallas)

## 📦 Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.1.2       # Gestión de estado
  http: ^1.2.2           # Consumo de APIs REST
  intl: ^0.19.0          # Formateo de fechas

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
```

## ⚙️ Configuración

### API Constants (`lib/core/constants/api_constants.dart`)
```dart
static const String baseUrl = 'http://localhost:8080/api';
static const String historias = '$baseUrl/historias';
static const String pacientes = '$baseUrl/pacientes';
static const String medicos = '$baseUrl/medicos';
```

**Nota:** Para producción, cambiar `localhost` por la URL del servidor.

## 🧪 Testing

```bash
# Ejecutar todos los tests
flutter test

# Ejecutar con coverage
flutter test --coverage
```

## 📱 Plataformas Soportadas
- ✅ Web (Chrome)
- ✅ Android
- ✅ iOS
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🐛 Solución de Problemas

### Error de conexión a la API
1. Verificar que el backend esté corriendo en `http://localhost:8080`
2. Revisar CORS en el backend
3. Verificar la URL en `api_constants.dart`

### Errores de overflow
Solucionados con:
- `isExpanded: true` en dropdowns
- `overflow: TextOverflow.ellipsis` en textos largos
- `SingleChildScrollView` en pantallas largas

### Yellow highlight en dropdowns
Solucionado con:
```dart
fillColor: Colors.white,
filled: true,
dropdownColor: Colors.white,
```

## 📸 Screenshots
*(Agregar capturas de pantalla de la aplicación)*

## 👨‍💻 Autor
Dylan - Universidad Peruana Unión

## 📄 Licencia
Este proyecto es parte de un trabajo académico.

## 🔗 Enlaces
- **Backend:** https://github.com/N-DylanKdzx/Backend_HC
- **Flutter Docs:** https://flutter.dev/docs
- **Material Design 3:** https://m3.material.io
