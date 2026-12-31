import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'service/firebase_bootstrap.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseBootstrap.initialize();
  runApp(const IntrovaApp());
}
