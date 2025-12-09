class IngredientModel {
  final String name;
  final double? caloriesPer100g;
  final double? weight;

  IngredientModel({
    required this.name,
    this.caloriesPer100g,
    this.weight,
  });

  factory IngredientModel.fromJson(Map<String, dynamic> json) {
    return IngredientModel(
      name: json['name'] as String,
      caloriesPer100g: (json['caloriesPer100g'] as num?)?.toDouble(),
      weight: (json['weight'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'caloriesPer100g': caloriesPer100g,
        'weight': weight,
      };
}
