import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class VoiceRecorderService {
  VoiceRecorderService({
    AudioRecorder? recorder,
    AudioPlayer? player,
  })  : _recorder = recorder ?? AudioRecorder(),
        _player = player ?? AudioPlayer();

  final AudioRecorder _recorder;
  final AudioPlayer _player;

  Stream<void> get onPlayerComplete => _player.onPlayerComplete;
  Stream<Duration> get onPositionChanged => _player.onPositionChanged;
  Stream<Duration> get onDurationChanged => _player.onDurationChanged;

  Future<bool> hasPermission() => _recorder.hasPermission();

  Future<void> startRecording() async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final String path;
    if (kIsWeb) {
      path = '';
    } else {
      final dir = await getApplicationDocumentsDirectory();
      path = '${dir.path}/introva_recording_$timestamp.m4a';
    }

    await _recorder.start(
      const RecordConfig(),
      path: path,
    );
  }

  Future<String?> stopRecording() => _recorder.stop();

  Future<void> play(String path) async {
    await _player.stop();
    if (kIsWeb) {
      await _player.play(UrlSource(path));
    } else {
      await _player.play(DeviceFileSource(path));
    }
  }

  Future<void> stopPlayback() => _player.stop();

  Future<void> dispose() async {
    await _recorder.dispose();
    await _player.dispose();
  }
}
