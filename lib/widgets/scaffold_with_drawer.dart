// lib/widgets/scaffold_with_drawer.dart
import 'package:flutter/material.dart';

class ScaffoldWithDrawer extends StatelessWidget {
  final Widget childScreen;

  const ScaffoldWithDrawer({Key? key, required this.childScreen}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
              ),
              child: Text(
                'Recipe Generator',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Главная'),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/');
              },
            ),
            ListTile(
              leading: Icon(Icons.restaurant_menu),
              title: Text('Рецепты'),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/recipes');
              },
            ),
            ListTile(
              leading: Icon(Icons.inventory),
              title: Text('Мои продукты'),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/my_ingredients');
              },
            ),
            ListTile(
              leading: Icon(Icons.favorite),
              title: Text('Избранное'),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/favorite_recipes');
              },
            ),
          ],
        ),
      ),
      body: childScreen,
    );
  }
}