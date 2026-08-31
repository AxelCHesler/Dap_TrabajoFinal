import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/providers/products_provider.dart';
import 'package:flutter_application_1/providers/auth_provider.dart';

class ProductsListScreen extends ConsumerWidget {
  const ProductsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productos = ref.watch(productsProvider);
    final usuario = ref.watch(authProvider).currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Flores disponibles"),
        actions: [
          IconButton(
            tooltip: "Cerrar sesión",
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(authProvider.notifier).logout();
              context.go("/login");
            },
          ),
        ],
      ),
      body: Column(
        children: [
          if (usuario != null)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                "Hola, ${usuario.nombre}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          Expanded(
            child: ListView.builder(
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final p = productos[index];
                return Card(
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        p.imagen,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) =>
                            const Icon(Icons.broken_image),
                      ),
                    ),
                    title: Text(p.nombre),
                    subtitle: Text(
                      "\$${p.precio.toStringAsFixed(2)} · Stock: ${p.stock}",
                    ),
                    trailing: const Icon(Icons.arrow_forward),
                    onTap: () {
                      context.go("/home_screen", extra: {"id": p.id});
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.go("/add_screen");
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
