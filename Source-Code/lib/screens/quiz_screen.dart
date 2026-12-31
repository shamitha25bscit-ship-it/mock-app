import 'package:material_ui/material_ui.dart';

import '../models/quiz_question.dart';
import '../service/firestore_service.dart';
import '../service/quiz_service.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, this.initialCategory = 'All'});

  final String initialCategory;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const _service = QuizService();

  late String _selectedCategory;
  late List<QuizQuestion> _questions;
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
    _questions = _service.questionsFor(_selectedCategory);
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _questions = _service.questionsFor(category);
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
    });
  }

  void _chooseOption(int index) {
    if (_selectedOption != null) return;
    final isCorrect = index == _questions[_currentIndex].correctIndex;
    setState(() {
      _selectedOption = index;
      if (isCorrect) _score++;
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 >= _questions.length) {
      setState(() => _finished = true);
      FirestoreService.instance.saveQuizResult(
        category: _selectedCategory,
        score: _score,
        total: _questions.length,
      );
    } else {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Confidence Quiz')),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              scrollDirection: Axis.horizontal,
              itemCount: QuizService.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = QuizService.categories[index];
                return ChoiceChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (_) => _selectCategory(category),
                );
              },
            ),
          ),
          Expanded(
            child: _finished
                ? _buildResult(theme, colors)
                : _buildQuestion(theme, colors),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestion(ThemeData theme, ColorScheme colors) {
    final question = _questions[_currentIndex];
    final answered = _selectedOption != null;
    final progress = (_currentIndex + 1) / _questions.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${_questions.length}',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const Spacer(),
            Text(
              'Score: $_score',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: colors.primaryContainer.withValues(alpha: 0.45),
          ),
        ),
        const SizedBox(height: 18),
        Card(
          color: colors.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question.category,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  question.question,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < question.options.length; i++) ...[
          _OptionCard(
            label: question.options[i],
            answered: answered,
            isSelected: _selectedOption == i,
            isCorrect: i == question.correctIndex,
            onTap: () => _chooseOption(i),
          ),
          const SizedBox(height: 10),
        ],
        if (answered) ...[
          const SizedBox(height: 6),
          Card(
            color: _selectedOption == question.correctIndex
                ? Colors.green.withValues(alpha: 0.14)
                : colors.errorContainer.withValues(alpha: 0.5),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    _selectedOption == question.correctIndex
                        ? Icons.check_circle_rounded
                        : Icons.info_outline_rounded,
                    color: _selectedOption == question.correctIndex
                        ? Colors.green.shade700
                        : colors.onErrorContainer,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      question.explanation,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 50,
            child: FilledButton.icon(
              onPressed: _nextQuestion,
              icon: Icon(
                _currentIndex + 1 >= _questions.length
                    ? Icons.emoji_events_outlined
                    : Icons.arrow_forward_rounded,
              ),
              label: Text(
                _currentIndex + 1 >= _questions.length
                    ? 'See Score'
                    : 'Next Question',
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResult(ThemeData theme, ColorScheme colors) {
    final total = _questions.length;
    final percent = total == 0 ? 0 : ((_score / total) * 100).round();
    final message = percent >= 80
        ? 'Awesome confidence! You nailed this category.'
        : percent >= 50
            ? 'Good progress! Review a couple of tips and try again.'
            : 'Great start! Practice the guides and retake the quiz.';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          color: colors.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.emoji_events_rounded,
                  size: 56,
                  color: colors.primary,
                ),
                const SizedBox(height: 14),
                Text(
                  'Quiz Complete!',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$_score / $total ($percent%)',
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _restart,
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Retry Quiz'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.label,
    required this.answered,
    required this.isSelected,
    required this.isCorrect,
    required this.onTap,
  });

  final String label;
  final bool answered;
  final bool isSelected;
  final bool isCorrect;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    Color bgColor = colors.surfaceContainerLow;
    Color borderColor = colors.outlineVariant;
    IconData? trailingIcon;
    Color? iconColor;

    if (answered) {
      if (isCorrect) {
        bgColor = Colors.green.withValues(alpha: 0.14);
        borderColor = Colors.green.shade600;
        trailingIcon = Icons.check_circle_rounded;
        iconColor = Colors.green.shade700;
      } else if (isSelected) {
        bgColor = colors.errorContainer.withValues(alpha: 0.55);
        borderColor = colors.error;
        trailingIcon = Icons.cancel_rounded;
        iconColor = colors.error;
      }
    }

    return Material(
      color: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor, width: 1.2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: answered ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: isSelected || (answered && isCorrect)
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(trailingIcon, color: iconColor, size: 22),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
