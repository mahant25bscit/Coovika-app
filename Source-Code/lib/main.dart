import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/service_locator.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Warm up shared dependencies before the first frame.
  ServiceLocator.instance.recipeRepository.getCategories();

  runApp(const CoovikaApp());
}
