import 'ingredient_model.dart';

// filter.php only returns the id, name and picture of a meal.
// lookup.php, search.php and random.php return the whole recipe,
// so for list items the other fields simply stay empty.
class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final String youtubeUrl;
  final List<Ingredient> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.youtubeUrl = '',
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    // The API sends strIngredient1..20 and strMeasure1..20;
    // the unused ones are "" or null, so skip those.
    final ingredients = <Ingredient>[];
    for (var i = 1; i <= 20; i++) {
      final name = _text(json['strIngredient$i']);
      if (name.isEmpty) continue;
      ingredients.add(
        Ingredient(name: name, measure: _text(json['strMeasure$i'])),
      );
    }

    return Meal(
      id: _text(json['idMeal']),
      name: _text(json['strMeal']),
      thumbnail: _text(json['strMealThumb']),
      category: _text(json['strCategory']),
      area: _text(json['strArea']),
      instructions: _text(json['strInstructions']),
      youtubeUrl: _text(json['strYoutube']),
      ingredients: ingredients,
    );
  }

  bool get hasYoutube => youtubeUrl.isNotEmpty;

  // The instructions come as one block of text with \r\n between paragraphs.
  List<String> get steps => instructions
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();

  static String _text(dynamic value) =>
      value == null ? '' : value.toString().trim();
}
