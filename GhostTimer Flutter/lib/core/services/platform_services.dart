// Abstract interfaces isolating platform-specific behavior (Windows vs Android).

abstract class WindowService {
  Future<void> init();
  Future<void> setAlwaysOnTop(bool value);
}

abstract class HotkeyService {
  Future<void> registerDefaults({
    required void Function() onStartPause,
    required void Function() onReset,
  });
  Future<void> dispose();
}

abstract class AlarmService {
  Future<void> init();
  Future<void> triggerAlarm({required String title, required String body});
  Future<void> cancelAlarm();
}

abstract class AudioService {
  Future<void> playSound(String assetName);
  Future<void> stop();
}
