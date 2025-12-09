import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../widgets/recipe_card.dart';
import 'recipe_detail_screen.dart';

class FilteredRecipesScreen extends StatelessWidget {
  final List<Recipe> recipes;
  const FilteredRecipesScreen({super.key, required this.recipes});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Подходящие рецепты')),
      body: recipes.isEmpty
          ? const Center(child: Text('Нет подходящих рецептов.'))
          : ListView.builder(
              itemCount: recipes.length,
              itemBuilder: (context, index) => RecipeCard(
                recipe: recipes[index],
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: recipes[index]))),
              ),
            ),
    );
  }
}
