import 'package:material_ui/material_ui.dart';

import '../models/introva_item.dart';
import '../service/introva_service.dart';
import '../widgets/introva_card.dart';
import 'daily_tips_screen.dart';
import 'interview_guide_screen.dart';
import 'topics_guide_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const _service = IntrovaService();

  String _selectedCategory = 'All';

  void _showItemDetails(IntrovaItem item) {
    if (item.id == 'interview_intro') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const InterviewGuideScreen(),
        ),
      );
      return;
    }
    if (item.id == 'college_gd_topics') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const TopicsGuideScreen(),
        ),
      );
      return;
    }
    if (item.id == 'daily_confidence_tips') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const DailyTipsScreen(),
        ),
      );
      return;
    }
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.category,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                item.subtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              if (item.sampleText != null) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    item.sampleText!,
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Got it'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _service.search('', category: _selectedCategory);

    return Scaffold(
      appBar: AppBar(title: const Text('Explore Categories')),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              scrollDirection: Axis.horizontal,
              itemCount: IntrovaService.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = IntrovaService.categories[index];
                return ChoiceChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = category),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = items[index];
                return IntrovaCard(
                  item: item,
                  onTap: () => _showItemDetails(item),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
