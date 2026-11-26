import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/providers/products_provider.dart';

class EditScreen extends ConsumerStatefulWidget {
  const EditScreen({super.key});

  @override
  ConsumerState<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends ConsumerState<EditScreen> {
  late final TextEditingController _nombreController;
  late final TextEditingController _descripcionController;
  late final TextEditingController _precioController;
  late final TextEditingController _categoriaController;
  late final TextEditingController _imagenUrlController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final producto = ref.read(selectedProductProvider);
    _nombreController = TextEditingController(text: producto?.nombre ?? '');
    _descripcionController =
        TextEditingController(text: producto?.descripcion ?? '');
    _precioController =
        TextEditingController(text: producto?.precio.toString() ?? '');
    _categoriaController =
        TextEditingController(text: producto?.categoria ?? '');
    _imagenUrlController =
        TextEditingController(text: producto?.imagenUrl ?? '');
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _precioController.dispose();
    _categoriaController.dispose();
    _imagenUrlController.dispose();
    super.dispose();
  }

  Future<void> _actualizar() async {
    final productoActual = ref.read(selectedProductProvider);
    if (productoActual == null) return;

    final nombre = _nombreController.text.trim();
    final precio = double.tryParse(
      _precioController.text.trim().replaceAll(',', '.'),
    );

    if (nombre.isEmpty || precio == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingresá un nombre y un precio válido.'),
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final actualizado = productoActual.copyWith(
        nombre: nombre,
        descripcion: _descripcionController.text.trim(),
        precio: precio,
        categoria: _categoriaController.text.trim().isEmpty
            ? 'General'
            : _categoriaController.text.trim(),
        imagenUrl: _imagenUrlController.text.trim(),
      );

      await ref.read(productsControllerProvider).editProduct(actualizado);
      if (mounted) {
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al actualizar: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar producto')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descripcionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _precioController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Precio',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _categoriaController,
              decoration: const InputDecoration(
                labelText: 'Categoría',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _imagenUrlController,
              decoration: const InputDecoration(
                labelText: 'URL de la imagen',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _actualizar,
                child: _isSaving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Guardar cambios'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}