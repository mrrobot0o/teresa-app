import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsState {
  final String serverUrl;
  final String apiKey;
  final bool wakeWordEnabled;
  final bool voiceResponseEnabled;
  final String language;

  SettingsState({
    this.serverUrl = '',
    this.apiKey = '',
    this.wakeWordEnabled = true,
    this.voiceResponseEnabled = true,
    this.language = 'ar',
  });

  SettingsState copyWith({
    String? serverUrl,
    String? apiKey,
    bool? wakeWordEnabled,
    bool? voiceResponseEnabled,
    String? language,
  }) {
    return SettingsState(
      serverUrl: serverUrl ?? this.serverUrl,
      apiKey: apiKey ?? this.apiKey,
      wakeWordEnabled: wakeWordEnabled ?? this.wakeWordEnabled,
      voiceResponseEnabled: voiceResponseEnabled ?? this.voiceResponseEnabled,
      language: language ?? this.language,
    );
  }
}

class SettingsProvider extends StateNotifier<SettingsState> {
  SettingsProvider() : super(SettingsState());

  void setServerUrl(String url) {
    state = state.copyWith(serverUrl: url);
  }

  void setApiKey(String key) {
    state = state.copyWith(apiKey: key);
  }

  void setWakeWordEnabled(bool enabled) {
    state = state.copyWith(wakeWordEnabled: enabled);
  }

  void setVoiceResponseEnabled(bool enabled) {
    state = state.copyWith(voiceResponseEnabled: enabled);
  }

  void setLanguage(String language) {
    state = state.copyWith(language: language);
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsProvider, SettingsState>((ref) {
  return SettingsProvider();
});
