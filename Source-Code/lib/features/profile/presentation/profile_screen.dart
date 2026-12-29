import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/app_empty_state.dart';

/// Preferences, theme controls and app information.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const AppEmptyState(
        icon: Icons.person_rounded,
        title: 'Your kitchen profile',
        message:
            'Preferences, theme settings and Coovika v${AppConstants.appVersion} details will appear here.',
      ),
    );
  }
}
