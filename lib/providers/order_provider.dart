import 'package:flutter/material.dart';
import '../models/models.dart';

class OrderProvider extends ChangeNotifier {
  Order? _currentOrder;
  OrderStatus _paymentStatus = OrderStatus.pending;
  PaymentNetwork? _selectedNetwork;

  Order? get currentOrder => _currentOrder;
  OrderStatus get paymentStatus => _paymentStatus;
  PaymentNetwork? get selectedNetwork => _selectedNetwork;

  void selectNetwork(PaymentNetwork network) {
    _selectedNetwork = network;
    notifyListeners();
  }

  void setOrder(Order order) {
    _currentOrder = order;
    notifyListeners();
  }

  void setPaymentStatus(OrderStatus status) {
    _paymentStatus = status;
    notifyListeners();
  }

  Future<bool> processPayment() async {
    _paymentStatus = OrderStatus.processing;
    notifyListeners();

    // Simulate backend MoMo payment trigger
    await Future.delayed(const Duration(seconds: 3));

    // Simulate success (in production, this would be a webhook/polling result)
    _paymentStatus = OrderStatus.paid;
    notifyListeners();
    return true;
  }

  void reset() {
    _currentOrder = null;
    _paymentStatus = OrderStatus.pending;
    _selectedNetwork = null;
    notifyListeners();
  }
}
