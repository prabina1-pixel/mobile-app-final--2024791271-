import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesStorage {
  static const String _key = 'saved_favorite_meals';

  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) return [];

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      return decoded
          .whereType<Map>()
          .map((item) => Meal.fromSavedJson(Map<String, dynamic>.from(item)))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(meals.map((meal) => meal.toJson()).toList());
    await prefs.setString(_key, encoded);
  }

  Future<bool> isFavorite(String mealId) async {
    final meals = await getFavorites();
    return meals.any((meal) => meal.id == mealId);
  }

  Future<void> toggleFavorite(Meal meal) async {
    final meals = await getFavorites();
    final exists = meals.any((item) => item.id == meal.id);

    if (exists) {
      meals.removeWhere((item) => item.id == meal.id);
    } else {
      meals.insert(0, meal);
    }
    await saveFavorites(meals);
  }
}
