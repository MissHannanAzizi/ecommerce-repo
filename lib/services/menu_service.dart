import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/menu_item.dart';

class MenuService {
  
  // Fetch menu dari mock API
  static Future<List<MenuItem>> fetchMenu() async {
    final response = await http.get(
      Uri.parse('https://mocki.io/v1/d49a756c-73cd-4dc7-9787-611e3bba4b8a'),
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((item) => MenuItem.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load menu');
    }
  }

  // Prepare recommended and category menu
  static Map<String, dynamic> prepareMenuData(List<MenuItem> menuList) {
    final recommendedMenu = menuList.take(3).toList();
    final categoryMenu = {
      'Hottest': menuList.take(2).toList(),
      'Popular': menuList.skip(2).take(2).toList(),
      'New Combo': menuList.skip(4).take(2).toList(),
      'Top': menuList.skip(6).take(2).toList(),
    };

    return {
      'recommended': recommendedMenu,
      'category': categoryMenu,
    };
  }
}
