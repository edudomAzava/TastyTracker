import 'package:flutter/foundation.dart';
import 'recipe.dart';


class FavoriteManager with ChangeNotifier {
final List<Recipe> _favorites = [];


List<Recipe> get favorites => List.unmodifiable(_favorites);


bool isFavorite(String id) => _favorites.any((r) => r.id == id);


void addFavorite(Recipe recipe) {
if (!isFavorite(recipe.id)) {
_favorites.add(recipe);
notifyListeners();
}
}


void removeFavorite(String id) {
_favorites.removeWhere((r) => r.id == id);
notifyListeners();
}


void toggleFavorite(Recipe recipe) {
if (isFavorite(recipe.id)) removeFavorite(recipe.id);
else addFavorite(recipe);
}


void clearAllFavorites() {
_favorites.clear();
notifyListeners();
}
}