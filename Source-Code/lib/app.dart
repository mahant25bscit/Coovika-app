import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'features/splash/presentation/splash_screen.dart';
import 'theme/app_theme.dart';

/// Root widget that configures Material 3 theming and the splash entry point.
class CoovikaApp extends StatelessWidget {
  const CoovikaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}
