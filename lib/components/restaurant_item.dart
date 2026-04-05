import 'package:flutter/material.dart';
import '../models/restaurant.dart';

class RestaurantItem extends StatelessWidget {
  final Item item; // Or MenuItem depending on your class name

  const RestaurantItem({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. CHANGE THIS SECTION
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.network( // <--- Use .network instead of .asset
              item.imageUrl,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              // Handles loading errors (like the ones in your screenshot)
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 100,
                  height: 100,
                  color: Colors.grey[300],
                  child: const Icon(Icons.broken_image),
                );
              },
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  '\$${item.price}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}