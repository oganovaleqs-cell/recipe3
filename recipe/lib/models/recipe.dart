class Recipe {
  final int id;
  final String name;
  final String image;
  final double rating;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final String cuisine;
  final String difficulty;
  final List<String> ingredients;
  final List<String> instructions;

  const Recipe({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.cuisine,
    required this.difficulty,
    required this.ingredients,
    required this.instructions,
  });

  int get totalMinutes {
    final total = prepTimeMinutes + cookTimeMinutes;
    return total > 0 ? total : 15;
  }

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? 'Անանուն բաղադրատոմս',
      image: (json['image'] as String?) ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      prepTimeMinutes: (json['prepTimeMinutes'] as num?)?.toInt() ?? 0,
      cookTimeMinutes: (json['cookTimeMinutes'] as num?)?.toInt() ?? 0,
      cuisine: (json['cuisine'] as String?) ?? 'Ընդհանուր',
      difficulty: (json['difficulty'] as String?) ?? 'Միջին',
      ingredients: (json['ingredients'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      instructions: (json['instructions'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
    );
  }
}
