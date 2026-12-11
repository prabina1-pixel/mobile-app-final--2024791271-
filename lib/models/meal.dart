class Ingredient {
  final String name;
  final String measure;

  const Ingredient({required this.name, required this.measure});

  Map<String, dynamic> toJson() => {
        'name': name,
        'measure': measure,
      };

  factory Ingredient.fromJson(Map<String, dynamic> json) => Ingredient(
        name: (json['name'] ?? '').toString(),
        measure: (json['measure'] ?? '').toString(),
      );
}

class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final List<Ingredient> ingredients;

  const Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    final ingredients = <Ingredient>[];

    // TheMealDB uses strIngredient1...20 and strMeasure1...20.
    for (var i = 1; i <= 20; i++) {
      final ingredient = (json['strIngredient$i'] ?? '').toString().trim();
      final measure = (json['strMeasure$i'] ?? '').toString().trim();

      if (ingredient.isNotEmpty) {
        ingredients.add(
          Ingredient(name: ingredient, measure: measure),
        );
      }
    }

    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? 'Untitled recipe').toString(),
      thumbnail: (json['strMealThumb'] ?? '').toString(),
      category: (json['strCategory'] ?? '').toString(),
      area: (json['strArea'] ?? '').toString(),
      instructions: (json['strInstructions'] ?? '').toString(),
      ingredients: ingredients,
    );
  }

  // Used to save favorite recipes locally on the device.
  Map<String, dynamic> toJson() => {
        'idMeal': id,
        'strMeal': name,
        'strMealThumb': thumbnail,
        'strCategory': category,
        'strArea': area,
        'strInstructions': instructions,
        'ingredients': ingredients.map((e) => e.toJson()).toList(),
      };

  factory Meal.fromSavedJson(Map<String, dynamic> json) {
    final savedIngredients = json['ingredients'];
    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? 'Untitled recipe').toString(),
      thumbnail: (json['strMealThumb'] ?? '').toString(),
      category: (json['strCategory'] ?? '').toString(),
      area: (json['strArea'] ?? '').toString(),
      instructions: (json['strInstructions'] ?? '').toString(),
      ingredients: savedIngredients is List
          ? savedIngredients
              .whereType<Map>()
              .map((e) => Ingredient.fromJson(Map<String, dynamic>.from(e)))
              .toList()
          : const [],
    );
  }
}
