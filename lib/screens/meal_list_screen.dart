// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/async_state.dart';
import '../widgets/meal_card.dart';

class MealListScreen extends StatefulWidget {
  const MealListScreen({super.key, required this.categoryName});
  final String categoryName;

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi _api = MealApi();
  late Future<List<Meal>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.fetchMealsByCategory(widget.categoryName);
  }

  void _retry() {
    setState(() => _future = _api.fetchMealsByCategory(widget.categoryName));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: FutureBuilder<List<Meal>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingView(message: 'Loading meals...');
          }
          if (snapshot.hasError) {
            return ErrorView(
                message: snapshot.error.toString(), onRetry: _retry);
          }
          final meals = snapshot.data ?? [];
          if (meals.isEmpty) {
            return const EmptyView(
              title: 'No meals in this category',
              subtitle: 'Choose another category.',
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
