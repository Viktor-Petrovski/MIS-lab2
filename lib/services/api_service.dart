import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category_model.dart';
import '../models/meal_model.dart';

// Every call to TheMealDB (https://www.themealdb.com/api.php) goes through here.
class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  static Future<List<MealCategory>> getCategories() async {
    final data = await _get('categories.php');
    final list = data['categories'] as List? ?? [];
    return list.map((item) => MealCategory.fromJson(item)).toList();
  }

  static Future<List<Meal>> getMealsByCategory(String category) async {
    return _meals(await _get('filter.php', {'c': category}));
  }

  static Future<List<Meal>> searchMeals(String query) async {
    return _meals(await _get('search.php', {'s': query}));
  }

  // null when there is no meal with that id
  static Future<Meal?> getMealById(String id) async {
    final meals = _meals(await _get('lookup.php', {'i': id}));
    return meals.isEmpty ? null : meals.first;
  }

  static Future<Meal> getRandomMeal() async {
    final meals = _meals(await _get('random.php'));
    if (meals.isEmpty) {
      throw Exception('random.php did not return a meal');
    }
    return meals.first;
  }

  static Future<Map<String, dynamic>> _get(
    String endpoint, [
    Map<String, String>? params,
  ]) async {
    final uri = Uri.parse(
      '$_baseUrl/$endpoint',
    ).replace(queryParameters: params);
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('$endpoint failed with status ${response.statusCode}');
    }

    // Decode the bytes as UTF-8 ourselves: when the server doesn't send a
    // charset, response.body falls back to latin1 and breaks names like "Crème".
    return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
  }

  // "meals" is null when nothing matches, so that becomes an empty list.
  static List<Meal> _meals(Map<String, dynamic> data) {
    final list = data['meals'] as List? ?? [];
    return list.map((item) => Meal.fromJson(item)).toList();
  }
}
