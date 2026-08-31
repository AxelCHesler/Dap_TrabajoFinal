import 'package:flutter_riverpod/flutter_riverpod.dart';

class Product {
  final String id;
  String nombre;
  String descripcion;
  String imagen;
  double precio;
  int stock;

  Product({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.imagen,
    required this.precio,
    required this.stock,
  });
}

class ProductNotifier extends StateNotifier<List<Product>> {
  ProductNotifier()
    : super([
        Product(
          id: "1",
          nombre: "Rosa",
          descripcion: "Flor clásica de pétalos rojos, símbolo del amor.",
          imagen:
              "https://upload.wikimedia.org/wikipedia/commons/b/bf/Rosa_Red_Chateau01.jpg",
          precio: 1500,
          stock: 20,
        ),
        Product(
          id: "2",
          nombre: "Tulipán",
          descripcion:
              "Flor elegante de colores variados, muy popular en primavera.",
          imagen:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYggvXC1TFJWojWR2rSxJKjS-rZJrq2HZ75NJ3QV-RjA&s=10",
          precio: 1200,
          stock: 15,
        ),
        Product(
          id: "3",
          nombre: "Girasol",
          descripcion: "Flor amarilla grande que sigue la luz del sol.",
          imagen:
              "https://upload.wikimedia.org/wikipedia/commons/a/a9/A_sunflower.jpg",
          precio: 900,
          stock: 30,
        ),
      ]);

  void addProduct(Product p) => state = [...state, p];

  void editProduct(String id, Product p) {
    state = [
      for (final item in state)
        if (item.id == id) p else item,
    ];
  }

  void removeProduct(String id) {
    state = state.where((item) => item.id != id).toList();
  }
}

final productsProvider = StateNotifierProvider<ProductNotifier, List<Product>>((
  ref,
) {
  return ProductNotifier();
});
