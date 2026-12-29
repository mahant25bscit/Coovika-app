import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_empty_state.dart';

/// Browse every recipe in the collection.
class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipes')),
      body: const AppEmptyState(
        icon: Icons.menu_book_rounded,
        title: 'Recipes are being prepared',
        message:
            'Search, category filters and the full recipe list will live here.',
      ),
    );
  }
}
