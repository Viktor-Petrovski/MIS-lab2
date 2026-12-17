import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab2/models/category_model.dart';
import 'package:lab2/models/meal_model.dart';
import 'package:lab2/widgets/message_view.dart';

void main() {
  test('Meal.fromJson keeps only the filled ingredients, with measures', () {
    final meal = Meal.fromJson({
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strCategory': 'Chicken',
      'strArea': 'Japanese',
      'strInstructions': 'Preheat oven to 350.\r\n\r\nCook the rice.',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg',
      'strYoutube': 'https://www.youtube.com/watch?v=4aZr5hZXP_s',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': 'water',
      'strMeasure2': '1/2 cup',
      'strIngredient3': '',
      'strMeasure3': ' ',
      'strIngredient4': null,
      'strMeasure4': null,
    });

    expect(meal.name, 'Teriyaki Chicken Casserole');
    expect(meal.ingredients.length, 2);
    expect(meal.ingredients.first.name, 'soy sauce');
    expect(meal.ingredients.first.measure, '3/4 cup');
    expect(meal.steps, ['Preheat oven to 350.', 'Cook the rice.']);
    expect(meal.hasYoutube, isTrue);
  });

  test('A meal from filter.php only has id, name and picture', () {
    final meal = Meal.fromJson({
      'strMeal': 'Baked salmon with fennel & tomatoes',
      'strMealThumb':
          'https://www.themealdb.com/images/media/meals/1548772327.jpg',
      'idMeal': '52959',
    });

    expect(meal.id, '52959');
    expect(meal.ingredients, isEmpty);
    expect(meal.hasYoutube, isFalse);
  });

  test('MealCategory shows only the first paragraph of the description', () {
    final category = MealCategory.fromJson({
      'idCategory': '1',
      'strCategory': 'Beef',
      'strCategoryThumb': 'https://www.themealdb.com/images/category/beef.png',
      'strCategoryDescription':
          'Beef is the culinary name for meat from cattle.[1]\r\n\r\n'
          'Humans have been eating beef since prehistoric times.',
    });

    expect(category.name, 'Beef');
    expect(
      category.shortDescription,
      'Beef is the culinary name for meat from cattle.',
    );
  });

  testWidgets('MessageView calls onRetry when the button is tapped', (
    WidgetTester tester,
  ) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MessageView(
            icon: Icons.wifi_off,
            message: 'Грешка',
            onRetry: () => retried = true,
          ),
        ),
      ),
    );

    expect(find.text('Грешка'), findsOneWidget);
    await tester.tap(find.text('Обиди се повторно'));
    expect(retried, isTrue);
  });
}
