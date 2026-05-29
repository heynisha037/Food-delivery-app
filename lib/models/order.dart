import 'cart_item.dart';

enum OrderStatus { preparing, onTheWay, delivered }

class Order {
  const Order({
    required this.id,
    required this.restaurantName,
    required this.items,
    required this.total,
    required this.address,
    required this.placedAt,
    this.status = OrderStatus.preparing,
  });

  final String id;
  final String restaurantName;
  final List<CartItem> items;
  final double total;
  final String address;
  final DateTime placedAt;
  final OrderStatus status;

  String get statusLabel {
    switch (status) {
      case OrderStatus.preparing:
        return 'Preparing your order';
      case OrderStatus.onTheWay:
        return 'On the way';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }
}
