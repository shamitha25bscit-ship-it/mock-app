import 'package:material_ui/material_ui.dart';

class IntrovaItem {
  const IntrovaItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
}
