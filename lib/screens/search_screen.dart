import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/restaurant.dart';
import '../theme/app_theme.dart';
import '../widgets/restaurant_card.dart';
import 'restaurant_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  String _query = '';

  List<Restaurant> get _results {
    if (_query.isEmpty) return [];
    final q = _query.toLowerCase();
    return MockData.restaurants.where((r) {
      final nameMatch = r.name.toLowerCase().contains(q);
      final cuisineMatch = r.cuisine.toLowerCase().contains(q);
      final menuMatch = r.menu.any(
        (m) =>
            m.name.toLowerCase().contains(q) ||
            m.category.toLowerCase().contains(q),
      );
      return nameMatch || cuisineMatch || menuMatch;
    }).toList();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Search',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _controller,
                autofocus: false,
                onChanged: (v) => setState(() => _query = v.trim()),
                decoration: InputDecoration(
                  hintText: 'Restaurants, cuisines, dishes...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _controller.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 20),
              if (_query.isEmpty) ...[
                const Text(
                  'Popular searches',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ['Pizza', 'Burger', 'Sushi', 'Healthy', 'Dessert']
                      .map(
                        (tag) => ActionChip(
                          label: Text(tag),
                          onPressed: () {
                            _controller.text = tag;
                            setState(() => _query = tag);
                          },
                        ),
                      )
                      .toList(),
                ),
                const Spacer(),
                Center(
                  child: Column(
                    children: [
                      Icon(Icons.search, size: 64, color: Colors.grey.shade300),
                      const SizedBox(height: 12),
                      Text(
                        'Search for your favorite food',
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
              ] else if (_results.isEmpty)
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('🔍', style: TextStyle(fontSize: 64)),
                        const SizedBox(height: 12),
                        Text('No results for "$_query"'),
                        const Text(
                          'Try a different search term',
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: _results.length,
                    itemBuilder: (context, index) {
                      final r = _results[index];
                      return RestaurantCard(
                        restaurant: r,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                RestaurantDetailScreen(restaurantId: r.id),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
