import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/mock_data.dart';
import '../models/restaurant.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_fab.dart';
import '../widgets/food_image.dart';
import '../widgets/menu_item_tile.dart';
import 'cart_screen.dart';

class RestaurantDetailScreen extends StatelessWidget {
  const RestaurantDetailScreen({super.key, required this.restaurantId});

  final String restaurantId;

  @override
  Widget build(BuildContext context) {
    final restaurant = MockData.restaurantById(restaurantId);
    if (restaurant == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Restaurant not found')),
      );
    }

    return _RestaurantDetailBody(restaurant: restaurant);
  }
}

class _RestaurantDetailBody extends StatelessWidget {
  const _RestaurantDetailBody({required this.restaurant});

  final Restaurant restaurant;

  int _quantityForItem(CartProvider cart, String itemId) {
    final item = cart.items.where((i) => i.menuItem.id == itemId);
    return item.isEmpty ? 0 : item.first.quantity;
  }

  Future<void> _handleAdd(
    BuildContext context,
    CartProvider cart,
    dynamic menuItem,
  ) async {
    try {
      cart.addItem(menuItem, restaurant);
    } on CartRestaurantConflictException catch (e) {
      final replace = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Replace cart?'),
          content: Text(
            'Your cart has items from another restaurant. '
            'Start a new order from ${e.newRestaurantName}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Replace'),
            ),
          ],
        ),
      );
      if (replace == true && context.mounted) {
        cart.clearCartForNewRestaurant();
        cart.addItem(menuItem, restaurant);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 220,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      FoodImage(imageUrl: restaurant.imageUrl),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              AppTheme.background.withValues(alpha: 0.9),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        restaurant.name,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        restaurant.cuisine,
                        style: const TextStyle(color: AppTheme.textSecondary),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _InfoChip(
                            icon: Icons.star,
                            label: '${restaurant.rating} (${restaurant.reviewCount})',
                            color: AppTheme.warning,
                          ),
                          const SizedBox(width: 12),
                          _InfoChip(
                            icon: Icons.access_time,
                            label: restaurant.deliveryTime,
                          ),
                          const SizedBox(width: 12),
                          _InfoChip(
                            icon: Icons.delivery_dining,
                            label: '\$${restaurant.deliveryFee.toStringAsFixed(2)}',
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Menu',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = restaurant.menu[index];
                    final qty = _quantityForItem(cart, item.id);
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: MenuItemTile(
                        item: item,
                        quantity: qty,
                        onAdd: () => _handleAdd(context, cart, item),
                        onRemove: () {
                          if (qty > 1) {
                            cart.updateQuantity(item.id, qty - 1);
                          } else {
                            cart.removeItem(item.id);
                          }
                        },
                      ),
                    );
                  },
                  childCount: restaurant.menu.length,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: CartFab(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.icon,
    required this.label,
    this.color,
  });

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color ?? AppTheme.textSecondary),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
