import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CartManager {
  CartManager._internal();
  static final CartManager instance = CartManager._internal();

  final List<Product> _items = <Product>[];
  final ValueNotifier<int> cartCount = ValueNotifier<int>(0);

  List<Product> get items => List.unmodifiable(_items);
  int get count => _items.length;

  void addItem(Product p) {
    _items.add(p);
    cartCount.value = _items.length;
  }

  void removeAt(int index) {
    if (index < 0 || index >= _items.length) return;
    _items.removeAt(index);
    cartCount.value = _items.length;
  }

  void clear() {
    _items.clear();
    cartCount.value = 0;
  }
}
