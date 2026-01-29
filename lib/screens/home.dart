import 'package:flutter/material.dart';
import '../models/menu_item.dart';
import '../widgets/recommended_list.dart';
import '../widgets/category_list.dart';
import '../widgets/search_bar.dart';
import '../services/menu_service.dart'; // import service

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firstName = ModalRoute.of(context)!.settings.arguments as String? ?? 'Foodie';

    return Scaffold(
      appBar: _appBar(),
      body: FutureBuilder<List<MenuItem>>(
        future: MenuService.fetchMenu(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            final menuList = snapshot.data!;
            final menuData = MenuService.prepareMenuData(menuList);

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _greetingSection(context, firstName),
                  const SizedBox(height: 24),
                  const SearchBarSection(),
                  const SizedBox(height: 24),
                  _recommendedSection(menuData['recommended']),
                  const SizedBox(height: 24),
                  _categorySection(menuData['category']),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  // =========================
  // AppBar
  // =========================
  AppBar _appBar() {
    return AppBar(
      title: const Text(''),
      leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
      actions: [IconButton(icon: const Icon(Icons.shopping_basket), onPressed: () {})],
    );
  }

  // =========================
  // Greeting Section
  // =========================
  Widget _greetingSection(BuildContext context, String firstName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: Theme.of(context).textTheme.headlineSmall,
            children: [
              TextSpan(text: 'Hello $firstName, '),
              TextSpan(
                text: 'What fruit salad combo do you want?',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  // =========================
  // Recommended Section
  // =========================
  Widget _recommendedSection(List<MenuItem> recommendedMenu) {
    return RecommendedList(recommendedMenu: recommendedMenu);
  }

  // =========================
  // Category Section
  // =========================
  Widget _categorySection(Map<String, List<MenuItem>> categoryMenu) {
    return MenuCategorySection(categoryMenu: categoryMenu);
  }
}
