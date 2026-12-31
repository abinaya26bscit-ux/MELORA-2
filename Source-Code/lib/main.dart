import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'providers/melora_controller.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await StorageService.init();
  final controller = MeloraController(storage: storage);
  runApp(MeloraApp(controller: controller));
}
