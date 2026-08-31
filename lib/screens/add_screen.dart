import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/providers/products_provider.dart';
import 'package:go_router/go_router.dart';

class AddScreen extends ConsumerStatefulWidget {
  const AddScreen({super.key});

  @override
  ConsumerState<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends ConsumerState<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final nombreController = TextEditingController();
  final descripcionController = TextEditingController();
  final imagenController = TextEditingController();
  final precioController = TextEditingController();
  final stockController = TextEditingController();

  @override
  void dispose() {
    nombreController.dispose();
    descripcionController.dispose();
    imagenController.dispose();
    precioController.dispose();
    stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agregar producto")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nombreController,
                decoration: const InputDecoration(labelText: "Nombre"),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? "Campo obligatorio"
                    : null,
              ),
              TextFormField(
                controller: descripcionController,
                decoration: const InputDecoration(labelText: "Descripción"),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? "Campo obligatorio"
                    : null,
              ),
              TextFormField(
                controller: imagenController,
                decoration: const InputDecoration(labelText: "URL Imagen"),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? "Campo obligatorio"
                    : null,
              ),
              TextFormField(
                controller: precioController,
                decoration: const InputDecoration(labelText: "Precio"),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return "Campo obligatorio";
                  final n = double.tryParse(v);
                  if (n == null || n < 0) return "Ingresá un precio válido";
                  return null;
                },
              ),
              TextFormField(
                controller: stockController,
                decoration: const InputDecoration(labelText: "Stock"),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return "Campo obligatorio";
                  final n = int.tryParse(v);
                  if (n == null || n < 0) return "Ingresá un stock válido";
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;

                  ref
                      .read(productsProvider.notifier)
                      .addProduct(
                        Product(
                          id: DateTime.now().microsecondsSinceEpoch.toString(),
                          nombre: nombreController.text.trim(),
                          descripcion: descripcionController.text.trim(),
                          imagen: imagenController.text.trim(),
                          precio: double.parse(precioController.text),
                          stock: int.parse(stockController.text),
                        ),
                      );
                  context.go("/products");
                },
                child: const Text("Guardar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
