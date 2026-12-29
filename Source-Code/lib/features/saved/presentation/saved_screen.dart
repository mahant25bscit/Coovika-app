import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_empty_state.dart';

/// Saved tab: recipes the user bookmarked to cook again.
class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: const AppEmptyState(
        icon: Icons.bookmark_rounded,
        title: 'No saved recipes yet',
        message: 'Tap the heart on any recipe to keep it here for later.',
      ),
    );
  }
}
