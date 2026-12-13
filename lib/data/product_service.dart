import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

class ProductService {
  Future<List<Product>> loadProducts() async {
    final String jsonString =
        await rootBundle.loadString('lib/data/products.json');

    final List<dynamic> jsonData = jsonDecode(jsonString);

    return jsonData
        .map((item) => Product.fromJson(item))
        .toList();
  }
}