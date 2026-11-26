import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/entities/producto.dart';

final productsProvider = StreamProvider<List<Producto>>((ref) {
  return FirebaseFirestore.instance
      .collection('productos')
      .snapshots()
      .map(
        (snapshot) => snapshot.docs
            .map((doc) => Producto.fromFirestore(doc))
            .toList(),
      );
});

final selectedProductIdProvider = StateProvider<String?>((ref) => null);

final selectedProductProvider = Provider<Producto?>((ref) {
  final selectedId = ref.watch(selectedProductIdProvider);
  final products = ref.watch(productsProvider).valueOrNull ?? [];

  if (selectedId == null) return null;

  for (final producto in products) {
    if (producto.id == selectedId) return producto;
  }

  return null;
});

final productsControllerProvider = Provider<ProductsController>((ref) {
  return ProductsController(FirebaseFirestore.instance);
});

class ProductsController {
  final FirebaseFirestore _firestore;

  ProductsController(this._firestore);

  CollectionReference get _collection => _firestore.collection('productos');

  Future<void> addProduct(Producto producto) async {
    await _collection.add(producto.toFirestore());
  }

  Future<void> editProduct(Producto producto) async {
    await _collection.doc(producto.id).update(producto.toFirestore());
  }

  Future<void> deleteProduct(String id) async {
    await _collection.doc(id).delete();
  }
}