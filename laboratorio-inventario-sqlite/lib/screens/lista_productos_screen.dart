import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/producto.dart';
import '../widgets/producto_card.dart';
import 'formulario_producto_screen.dart';

class ListaProductosScreen extends StatefulWidget {
  const ListaProductosScreen({super.key});

  @override
  State<ListaProductosScreen> createState() => _ListaProductosScreenState();
}

class _ListaProductosScreenState extends State<ListaProductosScreen> {
  List<Producto> _productos = [];
  bool _cargando = true;
  String? _error;

  @override
  void initState() { super.initState(); _cargar(); }

  Future<void> _cargar() async {
    setState(() { _cargando = true; _error = null; });
    try {
      final productos = await DatabaseHelper.instance.obtenerProductos();
      if (!mounted) return;
      setState(() { _productos = productos; _cargando = false; });
    } catch (error) {
      if (!mounted) return;
      setState(() { _error = error.toString(); _cargando = false; });
    }
  }

  Future<void> _abrirFormulario([Producto? producto]) async {
    final guardado = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => FormularioProductoScreen(producto: producto)));
    if (!mounted) return;
    if (guardado == true) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(producto == null ? 'Producto guardado' : 'Producto actualizado')));
      await _cargar();
    }
  }

  Future<void> _confirmarEliminacion(Producto producto) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar producto'),
        content: Text('¿Desea eliminar "${producto.nombre}"? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Eliminar')),
        ],
      ),
    );
    if (confirmar != true || !mounted || producto.id == null) return;
    try {
      await DatabaseHelper.instance.eliminarProducto(producto.id!);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Producto eliminado')));
      await _cargar();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error al eliminar: $error')));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Inventario'), actions: [IconButton(tooltip: 'Actualizar lista', onPressed: _cargar, icon: const Icon(Icons.refresh))]),
        body: _cargando
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.error_outline, size: 44), const SizedBox(height: 12), Text('Ocurrió un error al cargar los productos.\n$_error', textAlign: TextAlign.center), const SizedBox(height: 12), OutlinedButton(onPressed: _cargar, child: const Text('Reintentar'))])))
                : _productos.isEmpty
                    ? const Center(child: Padding(padding: EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.inventory_2_outlined, size: 56), SizedBox(height: 12), Text('No hay productos registrados.', style: TextStyle(fontSize: 18)), Text('Presione + para agregar el primero.')])) )
                    : RefreshIndicator(onRefresh: _cargar, child: ListView.builder(padding: const EdgeInsets.only(top: 8, bottom: 88), itemCount: _productos.length, itemBuilder: (context, index) { final producto = _productos[index]; return ProductoCard(producto: producto, onEditar: () => _abrirFormulario(producto), onEliminar: () => _confirmarEliminacion(producto)); })),
        floatingActionButton: FloatingActionButton(onPressed: () => _abrirFormulario(), tooltip: 'Agregar producto', child: const Icon(Icons.add)),
      );
}

