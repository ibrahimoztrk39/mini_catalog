import 'package:flutter/foundation.dart';
import '../models/product.dart';

class Cart extends ChangeNotifier {
  final List<Product> items = [];

  void addProduct(Product product) {
    items.add(product);
    notifyListeners();
  }

  void removeProduct(Product product) {
    items.remove(product);
    notifyListeners();
  }

  double get totalPrice {
    return items.fold(
      0,
      (total, product) => total + product.price,
    );
  }

  int get itemCount => items.length;
}