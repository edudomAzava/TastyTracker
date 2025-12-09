import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import '../models/ingredient.dart';

class IngredientService with ChangeNotifier {
  List<String> _availableIngredients = [];
  final List<String> _userIngredients = [];

  Future<void> loadAvailableIngredients() async {
    try {
      final String response = await rootBundle.loadString('assets/data/ingredients.json');
      final data = json.decode(response) as List;
      _availableIngredients = data.map((json) => IngredientModel.fromJson(json).name).toList();
      print("ФАЙЛ ПРОЧИТАН: $response");
      print("РАЗОБРАННЫЕ ДАННЫЕ: $data");
      print("СПИСОК ИНГРЕДИЕНТОВ: $_availableIngredients");
    } catch (e) {
      print("Ошибка загрузки доступных ингредиентов: $e");
      _availableIngredients = []; 
    }
    notifyListeners();
  }

  List<String> getAvailableIngredients() {
    return List.from(_availableIngredients);
  }

  List<String> getUserIngredients() {
    return List.from(_userIngredients);
  }

  void addFromAvailable(String ingredientName) {
    if (!_userIngredients.any((e) => e.toLowerCase() == ingredientName.toLowerCase())
        && _availableIngredients.any((e) => e.toLowerCase() == ingredientName.toLowerCase())) {
      _userIngredients.add(ingredientName);
      notifyListeners();
    }
  }

  void addCustom(String ingredientName) {
    final name = ingredientName.trim();
    if (name.isEmpty) return;
    if (!_userIngredients.any((e) => e.toLowerCase() == name.toLowerCase())) {
      _userIngredients.add(name);
      notifyListeners();
    }
  }

  void removeIngredient(String ingredientName) {
    _userIngredients.removeWhere((e) => e.toLowerCase() == ingredientName.toLowerCase());
    notifyListeners();
  }

  List<String> getIngredientsList() {
    return List.from(_userIngredients);
  }

  void clearUserIngredients() {
    _userIngredients.clear();
    notifyListeners();
  }
}
