import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/self_intro_draft.dart';
import '../service/self_intro_storage.dart';
import '../service/voice_recorder_service.dart';
import '../widgets/section_header.dart';
import '../widgets/voice_recorder_card.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({
    super.key,
    this.storage = const SelfIntroStorage(),
    this.recorderService,
  });

  final SelfIntroStorage storage;
  final VoiceRecorderService? recorderService;

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  static const Map<String, String> _templates = {
    'Student':
        'Good morning everyone. My name is [Your Name]. I am studying [Course] '
            'at [College]. My skills include [Skill 1] and [Skill 2]. Outside '
            'academics, I enjoy [Hobby]. My career goal is to become a '
            '[Target Role]. Thank you!',
    'Fresher':
        'Hello, I am [Your Name], a recent [Degree] graduate from [College]. '
            'I built [Project] using [Skill/Tool]. I am a quick learner and '
            'eager to contribute to a growth-focused team.',
    'Interview':
        'Thank you for this opportunity. I am [Your Name], with experience in '
            '[Area/Project]. Recently I worked on [Key Achievement], which '
            'strengthened my [Skill]. I am excited to bring this value to your '
            'team.',
  };

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  List<SelfIntroDraft> _drafts = [];
  String? _editingId;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _contentController.addListener(_onTextChanged);
    _loadDrafts();
  }

  @override
  void dispose() {
    _contentController.removeListener(_onTextChanged);
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {});
  }

  Future<void> _loadDrafts() async {
    final loaded = await widget.storage.loadDrafts();
    if (!mounted) return;
    setState(() {
      _drafts = loaded;
      _isLoading = false;
    });
  }

  int get _wordCount {
    final text = _contentController.text.trim();
    if (text.isEmpty) return 0;
    return text.split(RegExp(r'\s+')).length;
  }

  int get _estimatedSeconds {
    final words = _wordCount;
    if (words == 0) return 0;
    return (words / 130 * 60).ceil();
  }

  void _applyTemplate(String label, String text) {
    setState(() {
      if (_titleController.text.trim().isEmpty) {
        _titleController.text = '$label Self Intro';
      }
      _contentController.text = text;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label template loaded — edit it to make it yours'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _saveDraft() async {
    final title = _titleController.text.trim().isEmpty
        ? 'My Self Intro'
        : _titleController.text.trim();
    final content = _contentController.text.trim();

    if (content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Write your self introduction before saving'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final now = DateTime.now();
    final updated = List<SelfIntroDraft>.from(_drafts);
    final wasEditing = _editingId != null;

    if (wasEditing) {
      final index = updated.indexWhere((d) => d.id == _editingId);
      if (index != -1) {
        updated[index] = updated[index].copyWith(
          title: title,
          content: content,
          updatedAt: now,
        );
      }
    } else {
      updated.insert(
        0,
        SelfIntroDraft(
          id: now.microsecondsSinceEpoch.toString(),
          title: title,
          content: content,
          updatedAt: now,
        ),
      );
    }

    await widget.storage.saveDrafts(updated);
    if (!mounted) return;

    FocusScope.of(context).unfocus();
    setState(() {
      _drafts = updated;
      _editingId = null;
      _titleController.clear();
      _contentController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(wasEditing ? 'Self intro updated' : 'Self intro saved'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _startEdit(SelfIntroDraft draft) {
    setState(() {
      _editingId = draft.id;
      _titleController.text = draft.title;
      _contentController.text = draft.content;
    });
  }

  void _cancelEdit() {
    FocusScope.of(context).unfocus();
    setState(() {
      _editingId = null;
      _titleController.clear();
      _contentController.clear();
    });
  }

  Future<void> _deleteDraft(SelfIntroDraft draft) async {
    final updated = _drafts.where((d) => d.id != draft.id).toList();
    await widget.storage.saveDrafts(updated);
    await widget.storage.deleteDraft(draft.id);
    if (!mounted) return;

    setState(() {
      _drafts = updated;
      if (_editingId == draft.id) {
        _editingId = null;
        _titleController.clear();
        _contentController.clear();
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Draft deleted'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _copyText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Copied to clipboard'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isEditing = _editingId != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Practice & Write')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          SectionHeader(
            title: isEditing ? 'Edit Your Self Intro' : 'Write Your Self Intro',
            subtitle: 'Draft, customize, save, and practice speaking it aloud',
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final entry in _templates.entries)
                ActionChip(
                  avatar: const Icon(Icons.auto_fix_high_rounded, size: 16),
                  label: Text('${entry.key} template'),
                  onPressed: () => _applyTemplate(entry.key, entry.value),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Card(
            color: colors.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    key: const ValueKey('intro_title_field'),
                    controller: _titleController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: 'Title',
                      hintText: 'e.g., College Intro, Interview Pitch',
                      filled: true,
                      fillColor: colors.surfaceContainerHigh,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    key: const ValueKey('intro_content_field'),
                    controller: _contentController,
                    minLines: 5,
                    maxLines: 10,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: 'Your Self Introduction',
                      hintText:
                          'Start writing your name, education/role, skills, strengths, and goal...',
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: colors.surfaceContainerHigh,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(
                        Icons.timer_outlined,
                        size: 16,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '$_wordCount words • ~$_estimatedSeconds sec read',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      if (_contentController.text.trim().isNotEmpty)
                        TextButton.icon(
                          onPressed: () =>
                              _copyText(_contentController.text.trim()),
                          icon: const Icon(Icons.copy_rounded, size: 16),
                          label: const Text('Copy'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      if (isEditing) ...[
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _cancelEdit,
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        flex: 2,
                        child: FilledButton.icon(
                          onPressed: _saveDraft,
                          icon: Icon(
                            isEditing
                                ? Icons.check_rounded
                                : Icons.bookmark_add_outlined,
                          ),
                          label: Text(
                            isEditing ? 'Save Changes' : 'Save Intro',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          VoiceRecorderCard(service: widget.recorderService),
          const SizedBox(height: 26),
          SectionHeader(
            title: 'Saved Intros',
            subtitle: _drafts.isEmpty
                ? 'Your saved introductions will appear here'
                : '${_drafts.length} saved ${_drafts.length == 1 ? 'draft' : 'drafts'} (tap Edit to update)',
          ),
          const SizedBox(height: 12),
          if (_isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              ),
            )
          else if (_drafts.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.edit_note_rounded,
                    size: 40,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'No saved intros yet',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Pick a template or write your own above and tap Save Intro.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            )
          else
            for (final draft in _drafts) ...[
              Card(
                color: _editingId == draft.id
                    ? colors.primaryContainer.withValues(alpha: 0.45)
                    : colors.surfaceContainerLow,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              draft.title,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Copy',
                            icon: const Icon(Icons.copy_rounded, size: 20),
                            onPressed: () => _copyText(draft.content),
                          ),
                          IconButton(
                            tooltip: 'Edit',
                            icon: const Icon(Icons.edit_outlined, size: 20),
                            onPressed: () => _startEdit(draft),
                          ),
                          IconButton(
                            tooltip: 'Delete',
                            icon: Icon(
                              Icons.delete_outline_rounded,
                              size: 20,
                              color: colors.error,
                            ),
                            onPressed: () => _deleteDraft(draft),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        draft.content,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.45,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
        ],
      ),
    );
  }
}
