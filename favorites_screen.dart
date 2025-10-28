import 'package:flutter/material.dart';
import '../models/recipe.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // Keep track of favorite recipe IDs
  final Set<String> _favoriteIds = {};

  void toggleFavorite(String recipeId) {
    setState(() {
      if (_favoriteIds.contains(recipeId)) {
        _favoriteIds.remove(recipeId);
      } else {
        _favoriteIds.add(recipeId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get only the recipes that are marked as favorites
    final favoriteRecipes = sampleRecipes.where((r) => _favoriteIds.contains(r.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: Column(
        children: [
          // Show all recipes for selection
          Expanded(
            child: ListView.builder(
              itemCount: sampleRecipes.length,
              itemBuilder: (context, i) {
                final recipe = sampleRecipes[i];
                final isFav = _favoriteIds.contains(recipe.id);

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(recipe.imageUrl),
                      radius: 25,
                    ),
                    title: Text(recipe.title),
                    subtitle: Text(recipe.description),
                    trailing: IconButton(
                      icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : Colors.grey,
                      ),
                      onPressed: () => toggleFavorite(recipe.id),
                    ),
                    onTap: () {
                      Navigator.pushNamed(context, '/recipeDetail', arguments: recipe);
                    },
                  ),
                );
              },
            ),
          ),
          if (favoriteRecipes.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.blue.shade50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Your Favorite Recipes:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...favoriteRecipes.map((r) => Text('• ${r.title}')).toList(),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
