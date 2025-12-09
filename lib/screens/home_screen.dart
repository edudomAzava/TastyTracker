// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'recipes_screen.dart';
import 'my_ingredients_screen.dart';
import 'favorite_recipes_screen.dart';
// ИМПОРТИРУЕМ НОВЫЙ ВИДЖЕТ КАРУСЕЛИ
import '../widgets/appetizing_image_carousel.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Главная')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(child: Text('Меню')),
            ListTile(title: const Text('Главная'), onTap: () => Navigator.popAndPushNamed(context, HomeScreen.routeName)),
            ListTile(title: const Text('Рецепты'), onTap: () => Navigator.popAndPushNamed(context, RecipesScreen.routeName)),
            ListTile(title: const Text('Мои продукты'), onTap: () => Navigator.popAndPushNamed(context, MyIngredientsScreen.routeName)),
            ListTile(title: const Text('Избранное'), onTap: () => Navigator.popAndPushNamed(context, FavoriteRecipesScreen.routeName)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AppetizingImageCarousel(),
            const SizedBox(height: 16), 
          ],
        ),
      ),
    );
  }
}