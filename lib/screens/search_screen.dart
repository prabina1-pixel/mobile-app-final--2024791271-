
import 'dart:async';
import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/async_state.dart';
import '../widgets/meal_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi _api = MealApi();
  final TextEditingController _controller = TextEditingController();

  Timer? _debounce;
  List<Meal> _results = [];
  bool _loading = false;
  bool _searched = false;
  String? _error;

  void _onChanged(String value) {
    _debounce?.cancel();

    if (value.trim().isEmpty) {
      setState(() {
        _results = [];
        _loading = false;
        _searched = false;
        _error = null;
      });
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 500), () {
      _search(value);
    });
  }

  Future<void> _search(String value) async {
    _debounce?.cancel();

    if (value.trim().isEmpty) return;

    setState(() {
      _loading = true;
      _searched = true;
      _error = null;
    });

    try {
      final results = await _api.searchMeals(value.trim());

      if (!mounted) return;

      setState(() {
        _results = results;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  void _clearSearch() {
    _debounce?.cancel();
    _controller.clear();

    setState(() {
      _results = [];
      _loading = false;
      _searched = false;
      _error = null;
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search recipes'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
            child: TextField(
              controller: _controller,
              onChanged: _onChanged,
              textInputAction: TextInputAction.search,
              onSubmitted: _search,
              decoration: InputDecoration(
                hintText: 'Type a meal name, e.g. chicken',
                prefixIcon: const Icon(Icons.search),

                // Search and clear buttons
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.search),
                      tooltip: 'Search recipes',
                      onPressed: () {
                        _search(_controller.text);
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.clear),
                      tooltip: 'Clear search',
                      onPressed: _clearSearch,
                    ),
                  ],
                ),

                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: _loading
                ? const LoadingView(
                    message: 'Searching meals...',
                  )
                : _error != null
                    ? ErrorView(
                        message: _error!,
                        onRetry: () => _search(_controller.text),
                      )
                    : !_searched
                        ? const EmptyView(
                            title: 'Find your next meal',
                            subtitle: 'Enter a meal name in the search box.',
                            icon: Icons.restaurant_menu,
                          )
                        : _results.isEmpty
                            ? const EmptyView(
                                title: 'No meals found',
                                subtitle: 'Try another meal name.',
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.fromLTRB(
                                  12, 0, 12, 20,
                                ),
                                itemCount: _results.length,
                                itemBuilder: (_, index) =>
                                    MealCard(meal: _results[index]),
                              ),
          ),
        ],
      ),
    );
  }
}
