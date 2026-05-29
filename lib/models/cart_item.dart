import 'menu_item.dart';

class CartItem {
  const CartItem({
    required this.menuItem,
    required this.restaurantId,
    required this.restaurantName,
    this.quantity = 1,
  });

  final MenuItem menuItem;
  final String restaurantId;
  final String restaurantName;
  final int quantity;

  double get total => menuItem.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      menuItem: menuItem,
      restaurantId: restaurantId,
      restaurantName: restaurantName,
      quantity: quantity ?? this.quantity,
    );
  }
}
