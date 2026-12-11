import 'package:flutter/material.dart';
import 'screens/main_navigation.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RecipeExplorerApp());
}

class RecipeExplorerApp extends StatelessWidget {
  const RecipeExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFE56B3F);

    return MaterialApp(
      title: 'Recipe Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: orange),
        scaffoldBackgroundColor: const Color(0xFFFFFAF6),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFFAF6),
          foregroundColor: Color(0xFF282321),
          elevation: 0,
        ),
        // cardTheme: CardTheme(
        //   elevation: 1,
        //   color: Colors.white,
        //   shape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.circular(16),
        //   ),
        // ),
      ),
      home: const MainNavigation(),
    );
  }
}
