import 'package:material_ui/material_ui.dart';

class IntrovaItem {
  const IntrovaItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    this.keywords = const [],
    this.sampleText,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final IconData icon;
  final List<String> keywords;
  final String? sampleText;
}
