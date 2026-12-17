import 'package:material_ui/material_ui.dart';

import '../models/category_model.dart';
import 'net_image.dart';

class CategoryCard extends StatelessWidget {
  final MealCategory category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias, // keeps the tap effect inside the corners
      child: InkWell(
        onTap: () =>
            Navigator.pushNamed(context, '/meals', arguments: category),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              NetImage(
                url: category.thumbnail,
                width: 100,
                height: 75,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      category.shortDescription,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
