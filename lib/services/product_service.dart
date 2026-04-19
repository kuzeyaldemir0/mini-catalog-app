import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

class ProductService {
  static Future<List<Product>> loadProducts() async {
    final raw = await rootBundle.loadString('assets/products.json');
    final decoded = jsonDecode(raw);
    final data = decoded is Map<String, dynamic> ? decoded['data'] : null;
    if (data is! List) {
      return <Product>[];
    }
    return data
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList(growable: false);
  }
}
