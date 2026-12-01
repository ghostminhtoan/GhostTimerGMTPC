import 'dart:io' show Platform;
import '../../platforms/android/android_services.dart';
import '../../platforms/windows/windows_services.dart';
import 'audio_service_impl.dart';
import 'platform_services.dart';

class PlatformServices {
  final WindowService window;
  final HotkeyService hotkey;
  final AlarmService alarm;
  final AudioService audio;

  PlatformServices._({
    required this.window,
    required this.hotkey,
    required this.alarm,
    required this.audio,
  });

  factory PlatformServices.create() {
    if (Platform.isWindows) {
      return PlatformServices._(
        window: WindowsWindowService(),
        hotkey: WindowsHotkeyService(),
        alarm: WindowsAlarmService(),
        audio: AudioServiceImpl(),
      );
    }
    return PlatformServices._(
      window: AndroidWindowService(),
      hotkey: AndroidHotkeyService(),
      alarm: AndroidAlarmService(),
      audio: AudioServiceImpl(),
    );
  }
}
