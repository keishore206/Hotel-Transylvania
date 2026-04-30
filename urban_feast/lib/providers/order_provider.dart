import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';
import '../utils/delivery_utils.dart';

class OrderProvider extends ChangeNotifier {
  // TODO: Replace with your deployed Google Apps Script Web App URL
  static const String _googleSheetsWebhookUrl = 'YOUR_WEBHOOK_URL_HERE';

  final List<AppOrder> _orders = [];
  AppOrder? _currentOrder;
  bool _isLoading = false;

  List<AppOrder> get orders => _orders;
  AppOrder? get currentOrder => _currentOrder;
  bool get isLoading => _isLoading;

  List<AppOrder> get activeOrders => _orders
      .where((o) =>
          o.status != OrderStatus.delivered && o.status != OrderStatus.cancelled)
      .toList();

  List<AppOrder> get pastOrders => _orders
      .where((o) =>
          o.status == OrderStatus.delivered || o.status == OrderStatus.cancelled)
      .toList();

  Future<AppOrder?> placeOrder({
    required String userId,
    required List<CartItem> items,
    required double totalPrice,
    required String restaurantName,
    String restaurantImage = '',
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));

      final order = AppOrder(
        orderId: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        items: items
            .map((ci) => OrderItem(
                  name: ci.menuItem.name,
                  price: ci.menuItem.price,
                  quantity: ci.quantity,
                ))
            .toList(),
        totalPrice: totalPrice,
        orderTime: DateTime.now(),
        deliveryDate: DeliveryUtils.getDeliveryDate(),
        status: OrderStatus.placed,
        restaurantName: restaurantName,
        restaurantImage: restaurantImage,
      );

      _orders.insert(0, order);
      _currentOrder = order;
      
      // Try to send order to Google Sheets via Webhook
      if (_googleSheetsWebhookUrl != 'YOUR_WEBHOOK_URL_HERE') {
        try {
          await http.post(
            Uri.parse(_googleSheetsWebhookUrl),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
              'orderId': order.orderId,
              'userId': order.userId,
              'address': 'Madagadipet', // Add real address later
              'restaurantName': order.restaurantName,
              'items': order.items.map((i) => {'quantity': i.quantity, 'name': i.name}).toList(),
              'total': order.totalPrice,
              'status': order.status.name,
              'orderTime': order.orderTime.toIso8601String(),
            }),
          );
        } catch (e) {
          debugPrint('Error sending to Google Sheets: $e');
        }
      }

      _isLoading = false;
      notifyListeners();
      return order;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  void updateOrderStatus(String orderId, OrderStatus newStatus) {
    final index = _orders.indexWhere((o) => o.orderId == orderId);
    if (index >= 0) {
      final old = _orders[index];
      _orders[index] = AppOrder(
        orderId: old.orderId,
        userId: old.userId,
        items: old.items,
        totalPrice: old.totalPrice,
        orderTime: old.orderTime,
        deliveryDate: old.deliveryDate,
        status: newStatus,
        restaurantName: old.restaurantName,
        restaurantImage: old.restaurantImage,
      );
      if (_currentOrder?.orderId == orderId) {
        _currentOrder = _orders[index];
      }
      notifyListeners();
    }
  }

  void setCurrentOrder(AppOrder order) {
    _currentOrder = order;
    notifyListeners();
  }

  /// Add demo orders for showcasing order history
  void addDemoOrders() {
    if (_orders.isNotEmpty) return;

    _orders.addAll([
      AppOrder(
        orderId: 'ORD-1284',
        userId: 'user_001',
        items: [
          OrderItem(name: 'Zinger Burger Combo', price: 299, quantity: 1),
          OrderItem(name: 'Fries', price: 99, quantity: 1),
        ],
        totalPrice: 438,
        orderTime: DateTime.now().subtract(const Duration(days: 2)),
        deliveryDate: DateTime.now().subtract(const Duration(days: 2)),
        status: OrderStatus.delivered,
        restaurantName: 'KFC - Providence Mall',
      ),
      AppOrder(
        orderId: 'ORD-1280',
        userId: 'user_001',
        items: [
          OrderItem(name: 'Farmhouse Medium', price: 399, quantity: 1),
          OrderItem(name: 'Garlic Bread', price: 159, quantity: 1),
        ],
        totalPrice: 598,
        orderTime: DateTime.now().subtract(const Duration(days: 5)),
        deliveryDate: DateTime.now().subtract(const Duration(days: 5)),
        status: OrderStatus.delivered,
        restaurantName: "Domino's Pizza",
      ),
      AppOrder(
        orderId: 'ORD-1275',
        userId: 'user_001',
        items: [
          OrderItem(name: 'Mini Tiffin', price: 89, quantity: 2),
          OrderItem(name: 'Filter Coffee', price: 49, quantity: 1),
        ],
        totalPrice: 267,
        orderTime: DateTime.now().subtract(const Duration(days: 7)),
        deliveryDate: DateTime.now().subtract(const Duration(days: 7)),
        status: OrderStatus.cancelled,
        restaurantName: 'A2B - Adyar Ananda Bhavan',
      ),
    ]);
    notifyListeners();
  }
}
