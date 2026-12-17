import 'package:material_ui/material_ui.dart';

import '../models/ingredient_model.dart';
import 'net_image.dart';

class IngredientTile extends StatelessWidget {
  final Ingredient ingredient;

  const IngredientTile({super.key, required this.ingredient});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: NetImage(
        url: ingredient.imageUrl,
        width: 40,
        height: 40,
        fit: BoxFit.contain,
      ),
      title: Text(ingredient.name),
      subtitle: ingredient.measure.isEmpty ? null : Text(ingredient.measure),
    );
  }
}
