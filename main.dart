import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/recipe_list_screen.dart';
import 'screens/recipe_detail_screen.dart';
import 'screens/shopping_list_screen.dart';
import 'screens/meal_planner_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/search_screen.dart';
import 'screens/profile_screen.dart';


// import 'models/recipe.dart';

void main() => runApp(RecipeApp());

class RecipeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe Meal Planner',
      theme: ThemeData(primarySwatch: Colors.teal),
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => SplashScreen(),
        '/login': (_) => LoginScreen(),
        '/home': (_) => HomeScreen(),
        '/recipes': (_) => RecipeListScreen(),
        '/recipeDetail': (_) => RecipeDetailScreen(),
        '/shopping': (_) => ShoppingListScreen(),
        '/planner': (_) => MealPlannerScreen(),
        '/favorites': (_) => FavoritesScreen(),
        '/search': (_) => SearchScreen(),
        '/profile': (_) => ProfileScreen(),
      },
    );
  }
}
