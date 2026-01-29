import 'package:flutter/material.dart';

class MenuCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String price;
  final VoidCallback onAddPressed;

  const MenuCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.primaryColor; // warna oren
    final textTheme = theme.textTheme;

    // =========================
    // AspectRatio for fixed width:height ratio
    // =========================
    return AspectRatio(
      aspectRatio: 150 / 180, // width : height
      child: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Favorite icon (outline)
            Align(
              alignment: Alignment.topRight,
              child: Icon(Icons.favorite_border, color: primaryColor, size: 20),
            ),
            const SizedBox(height: 4),

            // Circle image
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(imageUrl),
            ),
            const SizedBox(height: 6),

            // Menu title
            Expanded(
              child: Center(
                child: Text(
                  title,
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const SizedBox(height: 6),

            // Price + Add icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                GestureDetector(
                  onTap: onAddPressed,
                  child: Icon(Icons.add_circle_outline, color: primaryColor, size: 24),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
