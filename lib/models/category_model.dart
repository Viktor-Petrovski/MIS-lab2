// One category from categories.php
class MealCategory {
  final String id;
  final String name;
  final String thumbnail;
  final String description;

  MealCategory({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  factory MealCategory.fromJson(Map<String, dynamic> json) {
    return MealCategory(
      id: _text(json['idCategory']),
      name: _text(json['strCategory']),
      thumbnail: _text(json['strCategoryThumb']),
      description: _text(json['strCategoryDescription']),
    );
  }

  // The API description is a few paragraphs with Wikipedia-style [1] markers;
  // the card only needs the first paragraph.
  String get shortDescription => description
      .replaceAll(RegExp(r'\[\d+\]'), '')
      .split('\n')
      .first
      .trim();

  static String _text(dynamic value) =>
      value == null ? '' : value.toString().trim();
}
