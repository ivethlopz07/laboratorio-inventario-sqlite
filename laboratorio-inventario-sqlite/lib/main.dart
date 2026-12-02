import 'package:flutter/material.dart';

import 'screens/lista_productos_screen.dart';

void main() => runApp(const InventarioApp());

class InventarioApp extends StatelessWidget {
  const InventarioApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Inventario',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF176B5B)), useMaterial3: true, inputDecorationTheme: const InputDecorationTheme(filled: true)),
        home: const ListaProductosScreen(),
      );
}
