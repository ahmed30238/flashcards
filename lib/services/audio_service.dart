import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class AudioService {
  static final AudioRecorder _audioRecord = AudioRecorder();
  static final AudioPlayer _audioPlayer = AudioPlayer();
  static bool _isRecording = false;

  static Future<String?> startRecording() async {
    try {
      // Check permission
      if (await _audioRecord.hasPermission()) {
        final directory = await getApplicationDocumentsDirectory();
        final path = '${directory.path}/${DateTime.now().millisecondsSinceEpoch}.m4a';

        await _audioRecord.start(
          RecordConfig(
            encoder: AudioEncoder.aacLc,
            bitRate: 128000,
            sampleRate: 44100,
          ),
          path: path,
        );
        _isRecording = true;
        return path;
      }
    } catch (e) {
      print('Error starting recording: $e');
    }
    return null;
  }

  static Future<String?> stopRecording() async {
    try {
      if (_isRecording) {
        final path = await _audioRecord.stop();
        _isRecording = false;
        return path;
      }
    } catch (e) {
      print('Error stopping recording: $e');
    }
    return null;
  }

  static Future<void> playRecording(String path) async {
    try {
      await _audioPlayer.play(DeviceFileSource(path));
    } catch (e) {
      print('Error playing recording: $e');
    }
  }

  static Future<void> stopPlaying() async {
    try {
      await _audioPlayer.stop();
    } catch (e) {
      print('Error stopping playback: $e');
    }
  }

  static bool get isRecording => _isRecording;

  static Future<void> dispose() async {
    try {
      await _audioPlayer.dispose();
      await _audioRecord.dispose();
    } catch (e) {
      print('Error disposing audio service: $e');
    }
  }
}