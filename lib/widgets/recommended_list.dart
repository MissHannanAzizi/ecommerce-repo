import 'package:flutter/material.dart';
import '../models/menu_item.dart';
import 'menu_card.dart';

class RecommendedList extends StatelessWidget {
  final List<MenuItem> recommendedMenu;

  const RecommendedList({super.key, required this.recommendedMenu});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // Card width & aspect ratio (same as MenuCard)
    const cardWidth = 150.0;
    const cardAspectRatio = 150 / 180;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        
        // Section title
        Text(
          'Recommended Combo',
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),

        // Horizontal menu list
        SizedBox(
          height: cardWidth / cardAspectRatio,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: recommendedMenu.length,
            itemBuilder: (context, index) {
              final item = recommendedMenu[index];
              return MenuCard(
                imageUrl: item.imageUrl,
                title: item.title,
                price: 'RM ${item.price.toStringAsFixed(2)}',
                onAddPressed: () => Navigator.pushNamed(context, '/order_received'),
              );
            },
          ),
        ),
      ],
    );
  }
}
