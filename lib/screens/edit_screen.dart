import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/providers/products_provider.dart';
import 'package:go_router/go_router.dart';

class EditScreen extends ConsumerStatefulWidget {
  final String id;
  const EditScreen({super.key, required this.id});

  @override
  ConsumerState<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends ConsumerState<EditScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController nombreController;
  late final TextEditingController descripcionController;
  late final TextEditingController imagenController;
  late final TextEditingController precioController;
  late final TextEditingController stockController;

  @override
  void initState() {
    super.initState();
    final productos = ref.read(productsProvider);
    final producto = productos.firstWhere((p) => p.id == widget.id);
    nombreController = TextEditingController(text: producto.nombre);
    descripcionController = TextEditingController(text: producto.descripcion);
    imagenController = TextEditingController(text: producto.imagen);
    precioController = TextEditingController(text: producto.precio.toString());
    stockController = TextEditingController(text: producto.stock.toString());
  }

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
    final productos = ref.watch(productsProvider);
    final existe = productos.any((p) => p.id == widget.id);
    if (!existe) {
      return Scaffold(
        appBar: AppBar(title: const Text("Editar")),
        body: const Center(child: Text("Producto no encontrado")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Editar producto")),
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
                      .editProduct(
                        widget.id,
                        Product(
                          id: widget.id,
                          nombre: nombreController.text.trim(),
                          descripcion: descripcionController.text.trim(),
                          imagen: imagenController.text.trim(),
                          precio: double.parse(precioController.text),
                          stock: int.parse(stockController.text),
                        ),
                      );
                  context.go("/products");
                },
                child: const Text("Guardar cambios"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
