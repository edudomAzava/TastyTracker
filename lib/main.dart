import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/favorite_manager.dart';
import 'services/recipe_service.dart';
import 'services/ingredient_service.dart';
import 'screens/home_screen.dart';
import 'screens/recipes_screen.dart';
import 'screens/my_ingredients_screen.dart';
import 'screens/favorite_recipes_screen.dart';


void main() async {
WidgetsFlutterBinding.ensureInitialized();
final recipeService = RecipeService();
await recipeService.loadRecipes(); // заранее загрузим

final ingredientService = IngredientService();
await ingredientService.loadAvailableIngredients(); // загрузим сразу


runApp(
MultiProvider(
providers: [
Provider<RecipeService>.value(value: recipeService),
ChangeNotifierProvider(create: (_) => FavoriteManager()),
ChangeNotifierProvider<IngredientService>.value(value: ingredientService),
],
child: const MyApp(),
),
);
}


class MyApp extends StatelessWidget {
const MyApp({super.key});


@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Recipe Generator',
theme: ThemeData(
primarySwatch: Colors.green,
useMaterial3: true,
),
initialRoute: HomeScreen.routeName,
routes: {
HomeScreen.routeName: (_) => const HomeScreen(),
RecipesScreen.routeName: (_) => const RecipesScreen(),
MyIngredientsScreen.routeName: (_) => const MyIngredientsScreen(),
FavoriteRecipesScreen.routeName: (_) => const FavoriteRecipesScreen(),
},
);
}
}