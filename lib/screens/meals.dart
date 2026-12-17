import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../widgets/meal_card.dart';
import '../widgets/message_view.dart';
import '../widgets/search_field.dart';

// All meals from the chosen category in a grid, with search.
// The category comes as a route argument from CategoryCard.
class MealsPage extends StatefulWidget {
  const MealsPage({super.key});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  late final MealCategory _category;
  Future<List<Meal>>? _mealsFuture; // every meal in the category
  Future<List<Meal>>? _searchFuture; // null while the search box is empty
  String _query = '';
  Timer? _debounce;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Route arguments can't be read in initState, so the first load is here.
    // didChangeDependencies can run again later, hence the null check.
    if (_mealsFuture == null) {
      _category = ModalRoute.of(context)!.settings.arguments as MealCategory;
      _mealsFuture = ApiService.getMealsByCategory(_category.name);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  // Wait until the user stops typing for a moment, then call the API once.
  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      final query = value.trim();
      setState(() {
        _query = query;
        _searchFuture = query.isEmpty ? null : _searchInCategory(query);
      });
    });
  }

  // search.php looks through all meals, so keep only this category's ones.
  Future<List<Meal>> _searchInCategory(String query) async {
    final results = await ApiService.searchMeals(query);
    final category = _category.name.toLowerCase();
    return results
        .where((meal) => meal.category.toLowerCase() == category)
        .toList();
  }

  void _reload() {
    setState(() {
      if (_query.isEmpty) {
        _mealsFuture = ApiService.getMealsByCategory(_category.name);
      } else {
        _searchFuture = _searchInCategory(_query);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_category.name)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: SearchField(
              hint: 'Пребарај јадења од ${_category.name}...',
              onChanged: _onSearchChanged,
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Meal>>(
              future: _searchFuture ?? _mealsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return MessageView(
                    icon: Icons.wifi_off,
                    message:
                        'Не можам да ги вчитам јадењата.\n'
                        'Провери ја интернет врската.',
                    onRetry: _reload,
                  );
                }

                final meals = snapshot.data!;

                if (meals.isEmpty) {
                  return MessageView(
                    icon: Icons.search_off,
                    message: _query.isEmpty
                        ? 'Нема јадења во оваа категорија.'
                        : 'Нема јадења за „$_query“ во ${_category.name}.',
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: meals.length,
                  itemBuilder: (context, index) => MealCard(meal: meals[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
