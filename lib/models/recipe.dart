
import 'ingredient.dart';

class Recipe {
  final String id;
  final String name;
  final String description;
  final String imageUrl; 
  final List<IngredientModel> ingredients;
  final List<String> steps;
  final int calories; 

  Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
    required this.calories,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final ing = (json['ingredients'] as List?)
            ?.map((e) => IngredientModel.fromJson(e as Map<String, dynamic>))
            .toList() ??
        <IngredientModel>[];

    if (json.containsKey('calories') && json['calories'] != null) {
      final c = json['calories'];
      if (c is num) {
        return Recipe(
          id: json['id'] as String,
          name: json['name'] as String,
          description: json['description'] as String,
          imageUrl: json['imageUrl'] as String,
          ingredients: ing,
          steps: List<String>.from(json['steps'] as List? ?? <String>[]),
          calories: c.toInt(),
        );
      }
    }

    double total = 0.0;
    for (final it in ing) {
      final w = it.weight;
      final cal100 = it.caloriesPer100g;
      if (w == null || cal100 == null) continue; //неполные записи
      total += (w / 100.0) * cal100;
    }

    return Recipe(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      ingredients: ing,
      steps: List<String>.from(json['steps'] as List? ?? <String>[]),
      calories: total.round(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'imageUrl': imageUrl,
        'ingredients': ingredients.map((e) => e.toJson()).toList(),
        'steps': steps,
        'calories': calories,
      };
}
