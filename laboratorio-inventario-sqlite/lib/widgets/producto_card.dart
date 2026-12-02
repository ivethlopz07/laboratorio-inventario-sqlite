import 'package:flutter/material.dart';

import '../models/producto.dart';

class ProductoCard extends StatelessWidget {
  const ProductoCard({
    super.key,
    required this.producto,
    required this.onEditar,
    required this.onEliminar,
  });

  final Producto producto;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(producto.nombre, style: Theme.of(context).textTheme.titleMedium)),
              IconButton(tooltip: 'Editar', onPressed: onEditar, icon: const Icon(Icons.edit_outlined)),
              IconButton(tooltip: 'Eliminar', onPressed: onEliminar, icon: const Icon(Icons.delete_outline)),
            ]),
            Text(producto.descripcion.isEmpty ? 'Sin descripción' : producto.descripcion),
            const SizedBox(height: 8),
           Text('Precio: \u0024${producto.precio.toStringAsFixed(2)}  Cantidad: ${producto.cantidad}')
          ]),
        ),
      );
}


