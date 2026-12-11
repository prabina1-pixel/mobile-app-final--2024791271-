import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  // TheMealDB public test key used for learning projects.
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<dynamic> _get(String endpoint) async {
    final uri = Uri.parse('$_baseUrl/$endpoint');
    final response = await http.get(uri).timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw Exception('Server error (${response.statusCode}). Please try again.');
    }
    return jsonDecode(response.body);
  }

  Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');
    final rows = data is Map ? data['categories'] : null;
    if (rows is! List) return [];
    return rows
        .whereType<Map>()
        .map((row) => Category.fromJson(Map<String, dynamic>.from(row)))
        .toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final encoded = Uri.encodeComponent(category);
    final data = await _get('filter.php?c=$encoded');
    final rows = data is Map ? data['meals'] : null;
    if (rows == null) return [];
    if (rows is! List) return [];
    return rows
        .whereType<Map>()
        .map((row) => Meal.fromJson(Map<String, dynamic>.from(row)))
        .toList();
  }

  Future<Meal?> fetchMealDetails(String id) async {
    final encoded = Uri.encodeComponent(id);
    final data = await _get('lookup.php?i=$encoded');
    final rows = data is Map ? data['meals'] : null;
    if (rows is! List || rows.isEmpty || rows.first is! Map) return null;
    return Meal.fromJson(Map<String, dynamic>.from(rows.first as Map));
  }

  Future<List<Meal>> searchMeals(String query) async {
    final encoded = Uri.encodeComponent(query.trim());
    final data = await _get('search.php?s=$encoded');
    final rows = data is Map ? data['meals'] : null;
    if (rows == null) return [];
    if (rows is! List) return [];
    return rows
        .whereType<Map>()
        .map((row) => Meal.fromJson(Map<String, dynamic>.from(row)))
        .toList();
  }
}
