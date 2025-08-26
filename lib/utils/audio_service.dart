// import 'package:flutter_sound/public/flutter_sound_recorder.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// class AudioService {
//   static final AudioPlayer _player = AudioPlayer();
//   static final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
//   static bool _isRecorderInitialized = false;
//
//   static Future<void> initialize() async {
//     if (!_isRecorderInitialized) {
//       await _recorder.openRecorder();
//       _isRecorderInitialized = true;
//     }
//   }
//
//   static Future<bool> requestPermissions() async {
//     final micPermission = await Permission.microphone.request();
//     return micPermission.isGranted;
//   }
//
//   static Future<String?> recordAudio(String fileName) async {
//     try {
//       if (!await requestPermissions()) {
//         return null;
//       }
//
//       await initialize();
//
//       final directory = await getApplicationDocumentsDirectory();
//       final filePath = '${directory.path}/$fileName.aac';
//
//       await _recorder.startRecorder(
//         toFile: filePath,
//       );
//
//       return filePath;
//     } catch (e) {
//       print('Recording error: $e');
//       return null;
//     }
//   }
//
//   static Future<void> stopRecording() async {
//     try {
//       await _recorder.stopRecorder();
//     } catch (e) {
//       print('Stop recording error: $e');
//     }
//   }
//
//   static Future<void> playAudio(String audioPath) async {
//     try {
//       if (audioPath.startsWith('assets/')) {
//         await _player.setAsset(audioPath);
//       } else {
//         await _player.setFilePath(audioPath);
//       }
//       await _player.play();
//     } catch (e) {
//       print('Play audio error: $e');
//     }
//   }
//
//   static Future<void> stopAudio() async {
//     try {
//       await _player.stop();
//     } catch (e) {
//       print('Stop audio error: $e');
//     }
//   }
//
//   static void dispose() {
//     _player.dispose();
//     _recorder.closeRecorder();
//   }
// }