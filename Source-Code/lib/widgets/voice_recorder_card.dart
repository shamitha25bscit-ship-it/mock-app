import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../service/voice_recorder_service.dart';

class VoiceRecorderCard extends StatefulWidget {
  const VoiceRecorderCard({super.key, this.service});

  final VoiceRecorderService? service;

  @override
  State<VoiceRecorderCard> createState() => _VoiceRecorderCardState();
}

class _VoiceRecorderCardState extends State<VoiceRecorderCard> {
  late final VoiceRecorderService _service;
  late final bool _ownsService;

  StreamSubscription<void>? _completeSub;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration>? _durationSub;
  Timer? _recordTimer;

  bool _isRecording = false;
  bool _isPlaying = false;
  String? _recordingPath;
  Duration _recordedDuration = Duration.zero;
  Duration _playPosition = Duration.zero;
  Duration _playDuration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ownsService = widget.service == null;
    _service = widget.service ?? VoiceRecorderService();

    _completeSub = _service.onPlayerComplete.listen((_) {
      if (!mounted) return;
      setState(() {
        _isPlaying = false;
        _playPosition = Duration.zero;
      });
    });
    _positionSub = _service.onPositionChanged.listen((pos) {
      if (!mounted) return;
      setState(() => _playPosition = pos);
    });
    _durationSub = _service.onDurationChanged.listen((dur) {
      if (!mounted) return;
      setState(() => _playDuration = dur);
    });
  }

  @override
  void dispose() {
    _recordTimer?.cancel();
    _completeSub?.cancel();
    _positionSub?.cancel();
    _durationSub?.cancel();
    if (_ownsService) {
      _service.dispose();
    }
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      _recordTimer?.cancel();
      try {
        final path = await _service.stopRecording();
        if (!mounted) return;
        setState(() {
          _isRecording = false;
          if (path != null && path.isNotEmpty) {
            _recordingPath = path;
          }
        });
        if (path != null && path.isNotEmpty) {
          _showMessage('Recording saved — tap Listen to play it back');
        }
      } catch (e) {
        if (!mounted) return;
        setState(() => _isRecording = false);
        _showMessage('Could not stop recording: $e');
      }
      return;
    }

    try {
      if (_isPlaying) {
        await _service.stopPlayback();
        setState(() {
          _isPlaying = false;
          _playPosition = Duration.zero;
        });
      }

      final allowed = await _service.hasPermission();
      if (!allowed) {
        _showMessage('Microphone permission is required to record audio');
        return;
      }

      await _service.startRecording();
      if (!mounted) return;
      setState(() {
        _isRecording = true;
        _recordingPath = null;
        _recordedDuration = Duration.zero;
        _playPosition = Duration.zero;
        _playDuration = Duration.zero;
      });
      _recordTimer?.cancel();
      _recordTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() {
          _recordedDuration += const Duration(seconds: 1);
        });
      });
    } catch (e) {
      _showMessage('Could not start recording: $e');
    }
  }

  Future<void> _togglePlayback() async {
    final path = _recordingPath;
    if (path == null || path.isEmpty) return;

    try {
      if (_isPlaying) {
        await _service.stopPlayback();
        if (!mounted) return;
        setState(() {
          _isPlaying = false;
          _playPosition = Duration.zero;
        });
      } else {
        await _service.play(path);
        if (!mounted) return;
        setState(() => _isPlaying = true);
      }
    } catch (e) {
      _showMessage('Could not play recording: $e');
    }
  }

  Future<void> _deleteRecording() async {
    if (_isPlaying) {
      await _service.stopPlayback();
    }
    if (!mounted) return;
    setState(() {
      _recordingPath = null;
      _isPlaying = false;
      _recordedDuration = Duration.zero;
      _playPosition = Duration.zero;
      _playDuration = Duration.zero;
    });
    _showMessage('Recording cleared');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hasRecording = _recordingPath != null && _recordingPath!.isNotEmpty;
    final progress = _playDuration.inMilliseconds > 0
        ? (_playPosition.inMilliseconds / _playDuration.inMilliseconds)
            .clamp(0.0, 1.0)
        : 0.0;

    return Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _isRecording
                        ? colors.errorContainer
                        : colors.primaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    _isRecording ? Icons.graphic_eq_rounded : Icons.mic_rounded,
                    color: _isRecording
                        ? colors.onErrorContainer
                        : colors.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Voice Practice Recorder',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _isRecording
                            ? 'Recording • ${_formatDuration(_recordedDuration)}'
                            : hasRecording
                                ? 'Recorded • ${_formatDuration(_recordedDuration)}'
                                : 'Record your self intro and listen back',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: _isRecording
                              ? colors.error
                              : colors.onSurfaceVariant,
                          fontWeight: _isRecording ? FontWeight.w700 : null,
                        ),
                      ),
                    ],
                  ),
                ),
                if (hasRecording && !_isRecording)
                  IconButton(
                    tooltip: 'Delete recording',
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      color: colors.error,
                    ),
                    onPressed: _deleteRecording,
                  ),
              ],
            ),
            if (hasRecording && !_isRecording) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: _isPlaying ? progress : 0.0,
                  minHeight: 5,
                  backgroundColor:
                      colors.primaryContainer.withValues(alpha: 0.45),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatDuration(_playPosition),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    _formatDuration(
                      _playDuration > Duration.zero
                          ? _playDuration
                          : _recordedDuration,
                    ),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _toggleRecording,
                    style: _isRecording
                        ? FilledButton.styleFrom(
                            backgroundColor: colors.error,
                            foregroundColor: colors.onError,
                          )
                        : null,
                    icon: Icon(
                      _isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                    ),
                    label: Text(_isRecording ? 'Stop' : 'Record'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: hasRecording && !_isRecording
                        ? _togglePlayback
                        : null,
                    icon: Icon(
                      _isPlaying
                          ? Icons.stop_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    label: Text(_isPlaying ? 'Stop' : 'Listen'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
