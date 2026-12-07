import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  // লোকাল প্রোডাক্ট লিস্ট (কমপক্ষে ৬টি প্রোডাক্ট)
  final List<Product> _products = const [
    Product(
      id: 'p1',
      name: 'Wireless Mechanical Keyboard',
      price: 1450,
      category: 'Electronics',
      iconCodePoint: 0xe325, // keyboard
    ),
    Product(
      id: 'p2',
      name: 'Ergonomic Wireless Mouse',
      price: 680,
      category: 'Electronics',
      iconCodePoint: 0xe3e8, // mouse
    ),
    Product(
      id: 'p3',
      name: 'Insulated Steel Water Bottle',
      price: 550,
      category: 'Lifestyle',
      iconCodePoint: 0xe33c, // local_drink
    ),
    Product(
      id: 'p4',
      name: 'Cotton Crew Neck T-Shirt',
      price: 620,
      category: 'Fashion',
      iconCodePoint: 0xe1d8, // checkroom
    ),
    Product(
      id: 'p5',
      name: 'USB-C Fast Charging Hub',
      price: 1250,
      category: 'Electronics',
      iconCodePoint: 0xe63c, // usb
    ),
    Product(
      id: 'p6',
      name: 'Classic Leather Backpack',
      price: 1890,
      category: 'Fashion',
      iconCodePoint: 0xe096, // backpack
    ),
    Product(
      id: 'p7',
      name: 'Desk LED Study Lamp',
      price: 950,
      category: 'Lifestyle',
      iconCodePoint: 0xe39e, // light
    ),
  ];

  final Map<String, CartItem> _items = {};
  String _searchQuery = '';
  String _selectedCategory = 'All';

  List<String> get categories {
    final set = <String>{'All'};
    for (final p in _products) {
      set.add(p.category);
    }
    return set.toList();
  }

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  // সার্চ ও ক্যাটাগরি অনুযায়ী ফিল্টার্ড প্রোডাক্ট
  List<Product> get filteredProducts {
    return _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'All' || product.category == _selectedCategory;
      final matchesQuery = _searchQuery.trim().isEmpty ||
          product.name.toLowerCase().contains(_searchQuery.trim().toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<CartItem> get cartItems => _items.values.toList();

  // AppBar-এ দেখানোর জন্য মোট আইটেম সংখ্যা
  int get totalItemCount {
    int count = 0;
    for (final item in _items.values) {
      count += item.quantity;
    }
    return count;
  }

  // Subtotal
  double get subtotal {
    double sum = 0;
    for (final item in _items.values) {
      sum += item.lineTotal;
    }
    return sum;
  }

  // Subtotal ৳2000 এর উপরে হলে 10% ডিসকাউন্ট
  bool get isDiscountEligible => subtotal > 2000;

  double get discountAmount => isDiscountEligible ? subtotal * 0.10 : 0.0;

  double get finalTotal => subtotal - discountAmount;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity += 1;
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void incrementQuantity(String productId) {
    if (_items.containsKey(productId)) {
      _items[productId]!.quantity += 1;
      notifyListeners();
    }
  }

  void decrementQuantity(String productId) {
    if (!_items.containsKey(productId)) return;
    final current = _items[productId]!;
    if (current.quantity > 1) {
      current.quantity -= 1;
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    if (_items.remove(productId) != null) {
      notifyListeners();
    }
  }

  void clearCart() {
    if (_items.isNotEmpty) {
      _items.clear();
      notifyListeners();
    }
  }
}