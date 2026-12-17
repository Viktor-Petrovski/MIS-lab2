import 'package:material_ui/material_ui.dart';

import '../models/meal_model.dart';
import 'net_image.dart';

// One tile in the meals grid: picture on top, name below.
class MealCard extends StatelessWidget {
  final Meal meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () =>
            Navigator.pushNamed(context, '/details', arguments: meal.id),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // cacheWidth: decode the 700px photo at grid size to save memory
            Expanded(child: NetImage(url: meal.thumbnail, cacheWidth: 400)),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                meal.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
