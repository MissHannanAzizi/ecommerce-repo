import 'package:flutter/material.dart';
import '../models/menu_item.dart';
import 'menu_card.dart';

class MenuCategorySection extends StatefulWidget {
  final Map<String, List<MenuItem>> categoryMenu;

  const MenuCategorySection({super.key, required this.categoryMenu});

  @override
  State<MenuCategorySection> createState() => _MenuCategorySectionState();
}

class _MenuCategorySectionState extends State<MenuCategorySection> {
  String activeCategory = 'Hottest';

  @override
  Widget build(BuildContext context) {
    final menuList = widget.categoryMenu[activeCategory] ?? [];
    final textTheme = Theme.of(context).textTheme;

    const cardWidth = 150.0;
    const cardAspectRatio = 150 / 180;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        
        // Category tabs
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: widget.categoryMenu.keys.map((cat) {
            final isActive = cat == activeCategory;
            return GestureDetector(
              onTap: () => setState(() => activeCategory = cat),
              child: Text(
                cat,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  color: Colors.black,
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 6),

        // Horizontal menu list
        SizedBox(
          height: cardWidth / cardAspectRatio,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: menuList.length,
            itemBuilder: (context, index) {
              final item = menuList[index];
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
