import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/recipe.dart';


class RecipeService {
final List<Recipe> _recipes = [];


Future<void> loadRecipes() async {
try {
final s = await rootBundle.loadString('assets/data/recipes.json');
final List data = json.decode(s) as List;
_recipes.clear();
_recipes.addAll(data.map((e) => Recipe.fromJson(e as Map<String, dynamic>)));
} catch (e) {
print('Ошибка загрузки рецептов: $e');
}
}


List<Recipe> getAll() => List.unmodifiable(_recipes);


Recipe? getById(String id) => _recipes.firstWhere((r) => r.id == id);


List<Recipe> filterByIngredients(List<String> userIngredients) {
final userSet = userIngredients.map((e) => e.toLowerCase()).toSet();
final scored = <MapEntry<Recipe, int>>[];


for (var r in _recipes) {
final ingNames = r.ingredients.map((i) => i.name.toLowerCase()).toList();
final common = ingNames.where((n) => userSet.contains(n)).length;
if (common > 0) scored.add(MapEntry(r, common));
}


scored.sort((a, b) => b.value.compareTo(a.value)); 
return scored.map((e) => e.key).toList();
}


List<Recipe> sortByCalories(List<Recipe> list, {bool ascending = true}) {
final copy = List<Recipe>.from(list);
copy.sort((a, b) => ascending ? a.calories.compareTo(b.calories) : b.calories.compareTo(a.calories));
return copy;
}
}