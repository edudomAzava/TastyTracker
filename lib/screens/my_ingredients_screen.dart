import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/ingredient_service.dart';
import '../services/recipe_service.dart';
import 'filtered_recipes_screen.dart';

class MyIngredientsScreen extends StatefulWidget {
  static const routeName = '/my_ingredients';
  const MyIngredientsScreen({super.key});

  @override
  State<MyIngredientsScreen> createState() => _MyIngredientsScreenState();
}

class _MyIngredientsScreenState extends State<MyIngredientsScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ingService = context.watch<IngredientService>();
    final recipeService = context.read<RecipeService>();

    final all = ingService.getAvailableIngredients();
    final selected = ingService.getUserIngredients();

    final query = _searchController.text.trim().toLowerCase();
    final filtered = query.isEmpty
        ? all
        : all.where((e) => e.toLowerCase().contains(query)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Мои продукты")),
      body: Column(
        children: [
          // ПОИСК
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: "Поиск ингредиентов...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final name = filtered[index];
                final isSelected = selected.contains(name);

                return ListTile(
                  title: Text(name),
                  trailing: isSelected
                      ? const Icon(Icons.check, color: Colors.green, size: 28)
                      : IconButton(
                          icon: const Icon(Icons.add, size: 28),
                          onPressed: () {
                            ingService.addCustom(name);
                          },
                        ),
                );
              },
            ),
          ),

          // ВЫБРАННЫЕ ПРОДУКТЫ
          if (selected.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade200,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Вы выбрали:",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: selected
                        .map(
                          (e) => Chip(
                            label: Text(e),
                            deleteIcon: const Icon(Icons.close),
                            onDeleted: () => ingService.removeIngredient(e),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),


          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ElevatedButton(
              onPressed: selected.isEmpty
                  ? null
                  : () {
                      final matched =
                          recipeService.filterByIngredients(selected);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FilteredRecipesScreen(
                            recipes: matched,
                          ),
                        ),
                      );
                    },
              child: const Text("Составить рецепт"),
            ),
          ),
        ],
      ),
    );
  }
}
