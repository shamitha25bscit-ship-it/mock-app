import 'package:material_ui/material_ui.dart';

import '../service/introva_service.dart';
import '../widgets/introva_card.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static const _service = IntrovaService();

  @override
  Widget build(BuildContext context) {
    final items = _service.getHighlights();

    return Scaffold(
      appBar: AppBar(title: const Text('Explore')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) => IntrovaCard(item: items[index]),
      ),
    );
  }
}
