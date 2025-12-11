class Recipe {
  final String title;
  final String image;
  final String description;
  final int calories;
  final int carbs;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.title,
    required this.image,
    required this.description,
    required this.calories,
    required this.carbs,
    required this.ingredients,
    required this.steps,
  });
}
