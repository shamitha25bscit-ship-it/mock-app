import 'package:material_ui/material_ui.dart';

import '../models/introva_item.dart';

class IntrovaService {
  const IntrovaService();

  List<IntrovaItem> getHighlights() {
    return const [
      IntrovaItem(
        id: 'screens',
        title: 'Screens',
        subtitle: 'Organized page views under lib/screens/',
        icon: Icons.layers_outlined,
      ),
      IntrovaItem(
        id: 'widgets',
        title: 'Widgets',
        subtitle: 'Reusable UI components under lib/widgets/',
        icon: Icons.widgets_outlined,
      ),
      IntrovaItem(
        id: 'models',
        title: 'Models',
        subtitle: 'Data structures under lib/models/',
        icon: Icons.schema_outlined,
      ),
      IntrovaItem(
        id: 'service',
        title: 'Service',
        subtitle: 'Data and app logic under lib/service/',
        icon: Icons.miscellaneous_services_outlined,
      ),
    ];
  }
}
