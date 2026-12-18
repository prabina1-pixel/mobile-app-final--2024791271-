// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';
import '../widgets/async_state.dart';

class MealDetailScreen extends StatefulWidget {
  const MealDetailScreen({
    super.key,
    required this.mealId,
    this.initialMeal,
  });

  final String mealId;
  final Meal? initialMeal;

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _favorites = FavoritesStorage();
  late Future<Meal?> _future;
  bool _isFavorite = false;
  bool _favoriteLoaded = false;

  @override
  void initState() {
    super.initState();
    _future = _api.fetchMealDetails(widget.mealId);
    _loadFavorite();
  }

  Future<void> _loadFavorite() async {
    final value = await _favorites.isFavorite(widget.mealId);
    if (!mounted) return;
    setState(() {
      _isFavorite = value;
      _favoriteLoaded = true;
    });
  }

  Future<void> _toggleFavorite(Meal meal) async {
    await _favorites.toggleFavorite(meal);
    if (!mounted) return;
    setState(() => _isFavorite = !_isFavorite);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFavorite
            ? 'Added to favorites'
            : 'Removed from favorites'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _retry() {
    setState(() => _future = _api.fetchMealDetails(widget.mealId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meal details')),
      body: FutureBuilder<Meal?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingView(message: 'Loading recipe details...');
          }
          if (snapshot.hasError) {
            return ErrorView(
                message: snapshot.error.toString(), onRetry: _retry);
          }

          final meal = snapshot.data ?? widget.initialMeal;
          if (meal == null) {
            return const EmptyView(
              title: 'Recipe not found',
              subtitle: 'The recipe details are not available.',
            );
          }

          return ListView(
            padding: const EdgeInsets.only(bottom: 28),
            children: [
              AspectRatio(
                aspectRatio: 16 / 10,
                child: Image.network(
                  meal.thumbnail,
                  fit: BoxFit.cover,
                  // ignore: unnecessary_underscores
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.orange.shade50,
                    child: const Icon(Icons.restaurant, size: 60),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        meal.name,
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Add or remove favorite',
                      onPressed: _favoriteLoaded
                          ? () => _toggleFavorite(meal)
                          : null,
                      icon: Icon(
                        _isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: _isFavorite ? Colors.red : null,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Text(
                  [
                    if (meal.category.isNotEmpty) meal.category,
                    if (meal.area.isNotEmpty) meal.area,
                  ].join(' • '),
                  style: TextStyle(color: Colors.grey.shade700),
                ),
              ),
              const SizedBox(height: 22),
              _sectionTitle('Ingredients'),
              if (meal.ingredients.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18),
                  child: Text('Ingredient information is not available.'),
                )
              else
                ...meal.ingredients.map(
                  (ingredient) => Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_outline,
                            size: 18, color: Color(0xFFE56B3F)),
                        const SizedBox(width: 10),
                        Expanded(child: Text(ingredient.name)),
                        Text(
                          ingredient.measure,
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 18),
              _sectionTitle('Cooking instructions'),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
                child: Text(
                  meal.instructions.isEmpty
                      ? 'Cooking instructions are not available.'
                      : meal.instructions,
                  style: const TextStyle(height: 1.55, fontSize: 15),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
        child: Text(
          title,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
      );
}
