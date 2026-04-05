import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';

class VoiceState {
  final bool isListening;
  final String recognizedText;
  final bool isSpeaking;

  VoiceState({
    this.isListening = false,
    this.recognizedText = '',
    this.isSpeaking = false,
  });

  VoiceState copyWith({
    bool? isListening,
    String? recognizedText,
    bool? isSpeaking,
  }) {
    return VoiceState(
      isListening: isListening ?? this.isListening,
      recognizedText: recognizedText ?? this.recognizedText,
      isSpeaking: isSpeaking ?? this.isSpeaking,
    );
  }
}

class VoiceProvider extends StateNotifier<VoiceState> {
  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();
  bool _initialized = false;

  VoiceProvider() : super(VoiceState()) {
    _initSpeech();
    _initTts();
  }

  Future<void> _initSpeech() async {
    _initialized = await _speech.initialize(
      onError: (error) => print('Speech error: $error'),
      onStatus: (status) => print('Speech status: $status'),
    );
  }

  Future<void> _initTts() async {
    await _tts.setLanguage('ar-SA');
    await _tts.setSpeechRate(0.5);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);
  }

  void startListening() {
    if (!_initialized) return;

    state = state.copyWith(isListening: true, recognizedText: '');
    
    _speech.listen(
      onResult: (result) {
        state = state.copyWith(recognizedText: result.recognizedWords);
        
        if (result.finalResult) {
          _processCommand(result.recognizedWords);
        }
      },
      listenFor: const Duration(seconds: 10),
      pauseFor: const Duration(seconds: 3),
    );
  }

  void stopListening() {
    _speech.stop();
    state = state.copyWith(isListening: false);
  }

  Future<void> speak(String text) async {
    state = state.copyWith(isSpeaking: true);
    await _tts.speak(text);
    state = state.copyWith(isSpeaking: false);
  }

  void _processCommand(String text) {
    if (text.isEmpty) return;
    
    // Process the recognized command
    // This will be connected to the API server
    print('Command received: $text');
  }
}

final voiceProvider = StateNotifierProvider<VoiceProvider, VoiceState>((ref) {
  return VoiceProvider();
});
