import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/producto.dart';

class FormularioProductoScreen extends StatefulWidget {
  const FormularioProductoScreen({super.key, this.producto});
  final Producto? producto;

  @override
  State<FormularioProductoScreen> createState() => _FormularioProductoScreenState();
}

class _FormularioProductoScreenState extends State<FormularioProductoScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombre;
  late final TextEditingController _descripcion;
  late final TextEditingController _precio;
  late final TextEditingController _cantidad;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    final p = widget.producto;
    _nombre = TextEditingController(text: p?.nombre ?? '');
    _descripcion = TextEditingController(text: p?.descripcion ?? '');
    _precio = TextEditingController(text: p?.precio.toString() ?? '');
    _cantidad = TextEditingController(text: p?.cantidad.toString() ?? '');
  }

  @override
  void dispose() {
    _nombre.dispose(); _descripcion.dispose(); _precio.dispose(); _cantidad.dispose();
    super.dispose();
  }

  String? _validarPrecio(String? value) {
    final parsed = double.tryParse((value ?? '').trim().replaceAll(',', '.'));
    if (parsed == null || !parsed.isFinite) return 'Ingrese un precio numérico.';
    if (parsed < 0) return 'El precio no puede ser negativo.';
    return null;
  }

  String? _validarCantidad(String? value) {
    final parsed = int.tryParse((value ?? '').trim());
    if (parsed == null) return 'Ingrese una cantidad entera válida.';
    if (parsed < 0) return 'La cantidad no puede ser negativa.';
    return null;
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _guardando = true);
    final previo = widget.producto;
    final producto = Producto(
      id: previo?.id,
      nombre: _nombre.text.trim(),
      descripcion: _descripcion.text.trim(),
      precio: double.parse(_precio.text.trim().replaceAll(',', '.')),
      cantidad: int.parse(_cantidad.text.trim()),
    );
    try {
      if (previo == null) {
        await DatabaseHelper.instance.insertarProducto(producto);
      } else {
        await DatabaseHelper.instance.actualizarProducto(producto);
      }
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error al guardar: $error')));
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.producto == null ? 'Nuevo producto' : 'Editar producto')),
        body: Form(
          key: _formKey,
          child: ListView(padding: const EdgeInsets.all(20), children: [
            TextFormField(
              controller: _nombre,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(labelText: 'Nombre', border: OutlineInputBorder()),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'El nombre es obligatorio.' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(controller: _descripcion, maxLines: 3, decoration: const InputDecoration(labelText: 'Descripción (opcional)', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextFormField(controller: _precio, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Precio', prefixText: '\$', border: OutlineInputBorder()), validator: _validarPrecio),
            const SizedBox(height: 16),
            TextFormField(controller: _cantidad, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Cantidad', border: OutlineInputBorder()), validator: _validarCantidad),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _guardando ? null : _guardar,
              icon: _guardando ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.save_outlined),
              label: Text(widget.producto == null ? 'Guardar' : 'Actualizar'),
            ),
          ]),
        ),
      );
}
