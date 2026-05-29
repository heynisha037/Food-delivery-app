import 'menu_item.dart';

class Restaurant {
  const Restaurant({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.reviewCount,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.imageUrl,
    required this.menu,
    this.isFeatured = false,
    this.distanceKm = 2.5,
  });

  final String id;
  final String name;
  final String cuisine;
  final double rating;
  final int reviewCount;
  final String deliveryTime;
  final double deliveryFee;
  final String imageUrl;
  final List<MenuItem> menu;
  final bool isFeatured;
  final double distanceKm;
}
