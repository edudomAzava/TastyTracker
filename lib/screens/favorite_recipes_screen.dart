import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/favorite_manager.dart';
import '../widgets/recipe_card.dart';
import 'recipe_detail_screen.dart';

class FavoriteRecipesScreen extends StatelessWidget {
  static const routeName = '/favorites';
  const FavoriteRecipesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = Provider.of<FavoriteManager>(context);
    final list = fav.favorites;

    return Scaffold(
      appBar: AppBar(title: const Text('Избранные рецепты')),
      body: list.isEmpty
          ? const Center(child: Text('Избранных нет.'))
          : ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) => RecipeCard(
                recipe: list[index],
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: list[index]))),
              ),
            ),
    );
  }
}
