import 'package:material_ui/material_ui.dart';

import '../models/category_model.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/message_view.dart';
import '../widgets/search_field.dart';

// Start screen: every meal category as a card, with search by name.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<MealCategory>> _categoriesFuture;
  String _query = '';

  @override
  void initState() {
    super.initState();
    // Loaded once here and not in build, so typing in the search box
    // only filters the list instead of calling the API again.
    _categoriesFuture = ApiService.getCategories();
  }

  void _reload() {
    setState(() {
      _categoriesFuture = ApiService.getCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Категории на јадења'),
        actions: [
          IconButton(
            tooltip: 'Рандом рецепт на денот',
            icon: const Icon(Icons.shuffle),
            onPressed: () => Navigator.pushNamed(context, '/random'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: SearchField(
              hint: 'Пребарај категории...',
              onChanged: (value) =>
                  setState(() => _query = value.trim().toLowerCase()),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<MealCategory>>(
              future: _categoriesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return MessageView(
                    icon: Icons.wifi_off,
                    message:
                        'Не можам да ги вчитам категориите.\n'
                        'Провери ја интернет врската.',
                    onRetry: _reload,
                  );
                }

                final categories = snapshot.data!
                    .where((c) => c.name.toLowerCase().contains(_query))
                    .toList();

                if (categories.isEmpty) {
                  return const MessageView(
                    icon: Icons.search_off,
                    message: 'Нема категорија што одговара на пребарувањето.',
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: categories.length,
                  itemBuilder: (context, index) =>
                      CategoryCard(category: categories[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
