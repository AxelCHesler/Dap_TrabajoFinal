import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/providers/products_provider.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerWidget {
  final String id;
  const HomeScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productos = ref.watch(productsProvider);
    final index = productos.indexWhere((p) => p.id == id);

    if (index == -1) {
      return Scaffold(
        appBar: AppBar(title: const Text("Detalle")),
        body: const Center(child: Text("Producto no encontrado")),
      );
    }

    final producto = productos[index];

    return Scaffold(
      appBar: AppBar(title: Text(producto.nombre)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(
              producto.imagen,
              height: 250,
              errorBuilder: (context, error, stack) =>
                  const Icon(Icons.broken_image, size: 120),
            ),
            const SizedBox(height: 20),
            Text(
              producto.nombre,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(producto.descripcion, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text(
              "Precio: \$${producto.precio.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              "Stock: ${producto.stock}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.go("/edit_screen", extra: {"id": producto.id});
              },
              child: const Text("Editar"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                ref.read(productsProvider.notifier).removeProduct(producto.id);
                context.go("/products");
              },
              child: const Text("Eliminar"),
            ),
          ],
        ),
      ),
    );
  }
}
