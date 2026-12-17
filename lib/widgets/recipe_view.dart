import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_model.dart';
import 'ingredient_tile.dart';
import 'net_image.dart';

// The whole recipe: picture, name, category and area, YouTube link,
// ingredients and instructions. Used for both a chosen and a random meal.
class RecipeView extends StatelessWidget {
  final Meal meal;

  const RecipeView({super.key, required this.meal});

  Future<void> _openYoutube(BuildContext context) async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(meal.youtubeUrl),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Не можам да го отворам YouTube линкот.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        NetImage(url: meal.thumbnail, height: 280),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            meal.name,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (meal.category.isNotEmpty)
                Chip(
                  avatar: const Icon(Icons.restaurant_menu, size: 18),
                  label: Text(meal.category),
                ),
              if (meal.area.isNotEmpty)
                Chip(
                  avatar: const Icon(Icons.public, size: 18),
                  label: Text(meal.area),
                ),
            ],
          ),
        ),
        if (meal.hasYoutube)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: const Icon(
                  Icons.smart_display,
                  color: Colors.red,
                  size: 36,
                ),
                title: const Text('Гледај на YouTube'),
                subtitle: Text(
                  meal.youtubeUrl,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.open_in_new),
                onTap: () => _openYoutube(context),
              ),
            ),
          ),
        _SectionTitle('Состојки (${meal.ingredients.length})'),
        ...meal.ingredients.map(
          (ingredient) => IngredientTile(ingredient: ingredient),
        ),
        const _SectionTitle('Инструкции'),
        for (final step in meal.steps)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Text(step, style: textTheme.bodyLarge),
          ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}
