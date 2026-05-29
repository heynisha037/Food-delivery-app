import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../models/order.dart';
import '../models/restaurant.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  final List<Order> _orders = [];
  String? _activeRestaurantId;

  List<CartItem> get items => List.unmodifiable(_items);
  List<Order> get orders => List.unmodifiable(_orders);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(0, (sum, item) => sum + item.total);

  double get deliveryFee => _items.isEmpty ? 0 : 2.99;

  double get total => subtotal + deliveryFee;

  bool get isEmpty => _items.isEmpty;

  String? get activeRestaurantId => _activeRestaurantId;

  void addItem(MenuItem menuItem, Restaurant restaurant) {
    if (_activeRestaurantId != null &&
        _activeRestaurantId != restaurant.id &&
        _items.isNotEmpty) {
      throw CartRestaurantConflictException(restaurant.name);
    }

    _activeRestaurantId = restaurant.id;
    final index = _items.indexWhere((i) => i.menuItem.id == menuItem.id);

    if (index >= 0) {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity + 1,
      );
    } else {
      _items.add(
        CartItem(
          menuItem: menuItem,
          restaurantId: restaurant.id,
          restaurantName: restaurant.name,
        ),
      );
    }
    notifyListeners();
  }

  void removeItem(String menuItemId) {
    _items.removeWhere((i) => i.menuItem.id == menuItemId);
    if (_items.isEmpty) _activeRestaurantId = null;
    notifyListeners();
  }

  void updateQuantity(String menuItemId, int quantity) {
    if (quantity <= 0) {
      removeItem(menuItemId);
      return;
    }
    final index = _items.indexWhere((i) => i.menuItem.id == menuItemId);
    if (index >= 0) {
      _items[index] = _items[index].copyWith(quantity: quantity);
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    _activeRestaurantId = null;
    notifyListeners();
  }

  void clearCartForNewRestaurant() {
    _items.clear();
    _activeRestaurantId = null;
    notifyListeners();
  }

  Order placeOrder(String address) {
    final order = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      restaurantName: _items.first.restaurantName,
      items: List.from(_items),
      total: total,
      address: address,
      placedAt: DateTime.now(),
    );
    _orders.insert(0, order);
    clearCart();
    return order;
  }
}

class CartRestaurantConflictException implements Exception {
  CartRestaurantConflictException(this.newRestaurantName);
  final String newRestaurantName;
}
