import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_empty_state.dart';

/// Explore tab: browse and search the whole recipe collection.
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explore')),
      body: const AppEmptyState(
        icon: Icons.explore_rounded,
        title: 'Explore recipes',
        message:
            'Search, category filters and every Coovika recipe will live here.',
      ),
    );
  }
}
