import 'dart:math';
import 'package:flutter/material.dart';
import '../models/models.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  int _nextId = 1;

  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  bool get isEmpty => _items.isEmpty;
  bool get isNotEmpty => _items.isNotEmpty;

  double get subtotal =>
      _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get taxRate => 0.0; // No tax for now
  double get tax => subtotal * taxRate;
  double get total => subtotal + tax;

  void addItem(CartItem item) {
    _items.add(item);
    notifyListeners();
  }

  String generateCartItemId() {
    return 'cart_${_nextId++}_${DateTime.now().millisecondsSinceEpoch}';
  }

  void removeItem(String cartItemId) {
    _items.removeWhere((item) => item.cartItemId == cartItemId);
    notifyListeners();
  }

  void updateQuantity(String cartItemId, int newQuantity) {
    final index = _items.indexWhere((item) => item.cartItemId == cartItemId);
    if (index != -1) {
      if (newQuantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = newQuantity;
      }
      notifyListeners();
    }
  }

  void incrementQuantity(String cartItemId) {
    final index = _items.indexWhere((item) => item.cartItemId == cartItemId);
    if (index != -1) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String cartItemId) {
    final index = _items.indexWhere((item) => item.cartItemId == cartItemId);
    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void replaceItem(String cartItemId, CartItem newItem) {
    final index = _items.indexWhere((item) => item.cartItemId == cartItemId);
    if (index != -1) {
      _items[index] = newItem;
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    _nextId = 1;
    notifyListeners();
  }

  String generateOrderNumber() {
    final random = Random();
    final number = random.nextInt(9000) + 1000;
    return 'BB-$number';
  }
}
