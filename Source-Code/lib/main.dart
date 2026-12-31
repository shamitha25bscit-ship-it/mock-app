import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'service/daily_reminder_service.dart';
import 'service/firebase_bootstrap.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseBootstrap.initialize();
  await DailyReminderService.instance.initialize();
  runApp(const IntrovaApp());
}
