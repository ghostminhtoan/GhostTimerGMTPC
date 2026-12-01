import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hotkey_manager/hotkey_manager.dart';
import 'package:window_manager/window_manager.dart';
import '../../core/services/platform_services.dart';

class WindowsWindowService implements WindowService {
  @override
  Future<void> init() async {
    await windowManager.ensureInitialized();
    const options = WindowOptions(
      size: Size(240, 110),
      minimumSize: Size(190, 90),
      center: true,
      backgroundColor: Colors.black,
      skipTaskbar: false,
      titleBarStyle: TitleBarStyle.hidden,
      alwaysOnTop: true,
      title: 'GhostTimer',
    );
    await windowManager.waitUntilReadyToShow(options, () async {
      await windowManager.show();
      await windowManager.focus();
    });
  }

  @override
  Future<void> setAlwaysOnTop(bool value) async {
    await windowManager.setAlwaysOnTop(value);
  }
}

class WindowsHotkeyService implements HotkeyService {
  @override
  Future<void> registerDefaults({
    required void Function() onStartPause,
    required void Function() onReset,
  }) async {
    await hotKeyManager.unregisterAll();
    await hotKeyManager.register(
      HotKey(key: PhysicalKeyboardKey.space, modifiers: [HotKeyModifier.alt]),
      keyDownHandler: (_) => onStartPause(),
    );
    await hotKeyManager.register(
      HotKey(key: PhysicalKeyboardKey.keyR, modifiers: [HotKeyModifier.alt]),
      keyDownHandler: (_) => onReset(),
    );
  }

  @override
  Future<void> dispose() async {
    await hotKeyManager.unregisterAll();
  }
}

class WindowsAlarmService implements AlarmService {
  @override
  Future<void> init() async {}

  @override
  Future<void> triggerAlarm({required String title, required String body}) async {
    await windowManager.show();
    await windowManager.focus();
  }

  @override
  Future<void> cancelAlarm() async {}
}
