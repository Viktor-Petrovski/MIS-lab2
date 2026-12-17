import 'package:material_ui/material_ui.dart';

import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../widgets/message_view.dart';
import '../widgets/recipe_view.dart';

// One recipe. Normally the meal id comes as a route argument (from MealCard);
// with random: true (the shuffle button in the AppBar) a random meal is loaded.
class DetailsPage extends StatefulWidget {
  final bool random;

  const DetailsPage({super.key, this.random = false});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  Future<Meal?>? _mealFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Same as in MealsPage: the route argument is only readable from here on.
    _mealFuture ??= _loadMeal();
  }

  Future<Meal?> _loadMeal() {
    if (widget.random) {
      return ApiService.getRandomMeal();
    }
    final id = ModalRoute.of(context)!.settings.arguments as String;
    return ApiService.getMealById(id);
  }

  void _reload() {
    setState(() {
      _mealFuture = _loadMeal();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.random ? 'Рандом рецепт на денот' : 'Рецепт'),
        actions: [
          if (widget.random)
            IconButton(
              tooltip: 'Друг рецепт',
              icon: const Icon(Icons.refresh),
              onPressed: _reload,
            ),
        ],
      ),
      body: FutureBuilder<Meal?>(
        future: _mealFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return MessageView(
              icon: Icons.wifi_off,
              message:
                  'Не можам да го вчитам рецептот.\n'
                  'Провери ја интернет врската.',
              onRetry: _reload,
            );
          }

          final meal = snapshot.data;
          if (meal == null) {
            return const MessageView(
              icon: Icons.search_off,
              message: 'Рецептот не е пронајден.',
            );
          }

          return RecipeView(meal: meal);
        },
      ),
    );
  }
}
