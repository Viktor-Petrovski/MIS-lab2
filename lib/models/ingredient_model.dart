// One line of a recipe, e.g. "3/4 cup" + "soy sauce"
class Ingredient {
  final String name;
  final String measure;

  Ingredient({required this.name, required this.measure});

  // TheMealDB has a picture for every ingredient:
  // lowercase name, spaces replaced with underscores ("olive_oil-small.png").
  String get imageUrl {
    final fileName = Uri.encodeComponent(
      name.toLowerCase().replaceAll(' ', '_'),
    );
    return 'https://www.themealdb.com/images/ingredients/$fileName-small.png';
  }
}
