class OrderItem {
  final String name;
  final double price;
  final int quantity;

  OrderItem({
    required this.name,
    required this.price,
    required this.quantity,
  });

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      name: map['name'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      quantity: map['quantity'] ?? 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'quantity': quantity,
    };
  }
}

enum OrderStatus {
  placed,
  preparing,
  pickedUp,
  onTheWay,
  delivered,
  cancelled,
}

class AppOrder {
  final String orderId;
  final String userId;
  final List<OrderItem> items;
  final double totalPrice;
  final DateTime orderTime;
  final DateTime deliveryDate;
  final OrderStatus status;
  final String restaurantName;
  final String restaurantImage;

  AppOrder({
    required this.orderId,
    required this.userId,
    required this.items,
    required this.totalPrice,
    required this.orderTime,
    required this.deliveryDate,
    required this.status,
    required this.restaurantName,
    this.restaurantImage = '',
  });

  String get statusText {
    switch (status) {
      case OrderStatus.placed:
        return 'Order Placed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.pickedUp:
        return 'Picked Up From Providence Mall';
      case OrderStatus.onTheWay:
        return 'On The Way to Madagadipet';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  int get statusIndex {
    switch (status) {
      case OrderStatus.placed:
        return 0;
      case OrderStatus.preparing:
        return 1;
      case OrderStatus.pickedUp:
        return 2;
      case OrderStatus.onTheWay:
        return 3;
      case OrderStatus.delivered:
        return 4;
      case OrderStatus.cancelled:
        return -1;
    }
  }

  factory AppOrder.fromMap(Map<String, dynamic> map, String id) {
    return AppOrder(
      orderId: id,
      userId: map['userId'] ?? '',
      items: (map['items'] as List<dynamic>?)
              ?.map((e) => OrderItem.fromMap(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalPrice: (map['totalPrice'] ?? 0).toDouble(),
      orderTime: DateTime.tryParse(map['orderTime'] ?? '') ?? DateTime.now(),
      deliveryDate:
          DateTime.tryParse(map['deliveryDate'] ?? '') ?? DateTime.now(),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == (map['status'] ?? 'placed'),
        orElse: () => OrderStatus.placed,
      ),
      restaurantName: map['restaurantName'] ?? '',
      restaurantImage: map['restaurantImage'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'items': items.map((e) => e.toMap()).toList(),
      'totalPrice': totalPrice,
      'orderTime': orderTime.toIso8601String(),
      'deliveryDate': deliveryDate.toIso8601String(),
      'status': status.name,
      'restaurantName': restaurantName,
      'restaurantImage': restaurantImage,
    };
  }
}
