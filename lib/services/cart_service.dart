import 'package:flutter/material.dart';
import '../models/menu_item.dart';

class CartItem {
  final MenuItem product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => double.tryParse(product.price) ?? 0.0 * quantity;
}

class CartService extends ChangeNotifier {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  double get totalAmount {
    return _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  void addItem(MenuItem product) {
    final existingIndex = _items.indexWhere((ci) => ci.product.name == product.name);
    if (existingIndex != -1) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void increaseQuantity(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  void decreaseQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }
    notifyListeners();
  }

  void removeItem(CartItem item) {
    _items.remove(item);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  // Fake order history
  final List<Map<String, dynamic>> fakeOrders = [
    {
      'id': '#ORD001',
      'date': '2025-02-20',
      'total': 18.70,
      'status': 'Delivered',
      'items': ['Classic Matcha Latte ×2', 'Iced Americano ×1']
    },
    {
      'id': '#ORD002',
      'date': '2025-02-18',
      'total': 12.30,
      'status': 'Delivered',
      'items': ['Café Latte ×1', 'Matcha Strawberry Fusion ×1']
    },
  ];
}