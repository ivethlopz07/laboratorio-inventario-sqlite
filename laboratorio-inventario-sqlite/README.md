# E5_A1 Laboratorio App con base de datos local

**Estudiante:** Lidia Iveth Lopez Vasquez
**Asignatura:** Técnicas de Calidad de Software  
**Plataforma:** Android  
**Fecha de pruebas:** [02/12/2026]

## Objetivo del pryecto 

Aplicación móvil Flutter para administrar productos y guardar sus datos localmente en SQLite. La base `inventario.db` y la tabla `productos` se crean al primer arranque.

## Funciones implementadas

- Crear productos con nombre, descripción, precio y cantidad.
- Consultar y ordenar alfabéticamente los productos; mostrar estados de carga, lista vacía y error.
- Editar y eliminar productos con confirmación.
- Validar nombre obligatorio, precio numérico no negativo y cantidad entera no negativa.
- Conservar los productos localmente y mostrar confirmaciones mediante SnackBar.
- Separar modelo, acceso a datos, pantallas y widget de tarjeta.

## Tecnologías y requisitos

- Flutter estable (la consigna indica como referencia Flutter 3.44.8 y Dart 3.12.2).
- `sqflite: ^2.4.6` y `path: ^1.9.1`.
- Android Studio o Visual Studio Code, Android SDK y emulador o dispositivo Android.
- En la compilación mostrada por el equipo se solicitó NDK 28.2.13676358: instálalo desde **Android Studio → SDK Manager → SDK Tools → Show Package Details → NDK (Side by side)** si Gradle la solicita.

## Ejecutar en Android

Desde la raíz del proyecto:

```powershell
flutter pub get
flutter devices
flutter analyze
flutter run -d <ID_DEL_DISPOSITIVO>
```

Reemplaza `<ID_DEL_DISPOSITIVO>` por el ID mostrado por `flutter devices`, por ejemplo `emulator-5554`. La compilación de Android necesita que Flutter, Android SDK, las licencias del SDK y el NDK requerido estén configurados.

## Estructura

```text
lib/
├── main.dart
├── database/database_helper.dart
├── models/producto.dart
├── screens/
│   ├── lista_productos_screen.dart
│   └── formulario_producto_screen.dart
└── widgets/producto_card.dart
android/
docs/
├── matriz_pruebas.md
└── evidencias/
test/
```

`DatabaseHelper` utiliza un singleton, crea `inventario.db` y `productos`, y ejecuta INSERT, SELECT, UPDATE y DELETE. UPDATE y DELETE usan `whereArgs`; el código de interfaz no contiene sentencias SQL.

## Pruebas y evidencias



## Preparación de entrega en GitHub



## Conclusión

Con el desarrollo de este laboratorio aprendí a integrar SQLite en una aplicación móvil con Flutter y a organizar el código separando el modelo Producto, el acceso a la base de datos y la interfaz. También comprendí la importancia de validar la información y usar consultas parametrizadas para registrar, consultar, actualizar y eliminar productos.

La aplicación guarda los productos localmente para que puedan recuperarse al volver a abrirla. Las pruebas funcionales permiten comprobar estas operaciones, las validaciones y la persistencia de los datos; sus resultados deben reflejar lo que observe durante la ejecución en el emulador.
