import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_empty_state.dart';

/// Saved recipes the user wants to cook again.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: const AppEmptyState(
        icon: Icons.favorite_rounded,
        title: 'No favorites yet',
        message: 'Recipes you save will show up here for quick access.',
      ),
    );
  }
}
