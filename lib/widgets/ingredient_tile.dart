import 'package:flutter/material.dart';

class IngredientTile extends StatelessWidget {
  final String name;
  final VoidCallback? onDelete;

  const IngredientTile({super.key, required this.name, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(name),
      trailing: IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
    );
  }
}
