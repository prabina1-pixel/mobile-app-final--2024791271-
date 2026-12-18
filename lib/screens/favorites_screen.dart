// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../widgets/async_state.dart';
import '../widgets/meal_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage _storage = FavoritesStorage();
  late Future<List<Meal>> _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _future = _storage.getFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My favorites'),
        actions: [
          IconButton(
            tooltip: 'Refresh favorites',
            onPressed: () => setState(_load),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<Meal>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingView(message: 'Loading saved favorites...');
          }
          if (snapshot.hasError) {
            return ErrorView(
              message: snapshot.error.toString(),
              onRetry: () => setState(_load),
            );
          }
          final meals = snapshot.data ?? [];
          if (meals.isEmpty) {
            return const EmptyView(
              title: 'No favorites yet',
              subtitle:
                  'Open a recipe and tap the heart icon to save it here.',
              icon: Icons.favorite_border,
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
            itemCount: meals.length,
            itemBuilder: (_, index) => MealCard(meal: meals[index]),
          );
        },
      ),
    );
  }
}
