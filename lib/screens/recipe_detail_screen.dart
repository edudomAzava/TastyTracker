import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/recipe.dart';
import '../models/favorite_manager.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;
  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final fav = Provider.of<FavoriteManager>(context);
    final isFav = fav.isFavorite(widget.recipe.id);

    return Scaffold(
      appBar: AppBar(title: Text(widget.recipe.name)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(widget.recipe.imageUrl, height: 200, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 100)),
              ),
              const SizedBox(height: 12),
              Text(widget.recipe.name, style: Theme.of(context).textTheme.headlineSmall),
              Text('${widget.recipe.calories} ккал', style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 12),
              Text('Описание:', style: Theme.of(context).textTheme.titleMedium),
              Text(widget.recipe.description),
              const SizedBox(height: 12),
              Text('Ингредиенты:', style: Theme.of(context).textTheme.titleMedium),
              ...widget.recipe.ingredients.map((i) => Text('${i.name} — ${i.weight} г, ${i.caloriesPer100g} ккал/100г')),
              const SizedBox(height: 12),
              Text('Инструкция:', style: Theme.of(context).textTheme.titleMedium),
              ...widget.recipe.steps.asMap().entries.map((e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Text('${e.key + 1}. ${e.value}'),
              )),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          fav.toggleFavorite(widget.recipe);
          final msg = fav.isFavorite(widget.recipe.id) ? 'Добавлено в избранное' : 'Удалено из избранного';
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
          setState(() {});
        },
        child: Icon(fav.isFavorite(widget.recipe.id) ? Icons.favorite : Icons.favorite_border),
        backgroundColor: fav.isFavorite(widget.recipe.id) ? Colors.red : null,
      ),
    );
  }
}
