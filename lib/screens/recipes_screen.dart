import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/recipe_service.dart';
import '../widgets/recipe_card.dart';
import 'recipe_detail_screen.dart';

class RecipesScreen extends StatefulWidget {
  static const routeName = '/recipes';
  const RecipesScreen({super.key});

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  bool _sortAsc = true;

  @override
  Widget build(BuildContext context) {
    final rs = Provider.of<RecipeService>(context);
    final recipes = rs.getAll();
    final displayed = rs.sortByCalories(recipes, ascending: _sortAsc);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Рецепты'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () async {
              setState(() => _sortAsc = !_sortAsc);
            },
            tooltip: 'Сортировать по калориям',
          )
        ],
      ),
      body: ListView.builder(
        itemCount: displayed.length,
        itemBuilder: (context, index) {
          final r = displayed[index];
          return RecipeCard(
            recipe: r,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: r))),
          );
        },
      ),
    );
  }
}
