import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/timer_mode.dart';
import '../services/platform_factory.dart';

class TimerController extends ChangeNotifier {
  final PlatformServices services;

  TimerMode _mode = TimerMode.timer;
  Duration _timerDuration = const Duration(minutes: 5);
  Duration _remaining = const Duration(minutes: 5);
  Duration _elapsed = Duration.zero;
  bool _isRunning = false;
  Timer? _ticker;

  TimerController(this.services);

  TimerMode get mode => _mode;
  bool get isRunning => _isRunning;

  String get displayTime {
    if (_mode == TimerMode.clock) {
      final now = DateTime.now();
      return '${_two(now.hour)}:${_two(now.minute)}:${_two(now.second)}';
    }
    final d = _mode == TimerMode.timer ? _remaining : _elapsed;
    final hours = d.inHours;
    final mins = d.inMinutes.remainder(60);
    final secs = d.inSeconds.remainder(60);
    return hours > 0
        ? '${_two(hours)}:${_two(mins)}:${_two(secs)}'
        : '${_two(mins)}:${_two(secs)}';
  }

  String _two(int n) => n.toString().padLeft(2, '0');

  void setMode(TimerMode newMode) {
    if (_mode == newMode) return;
    pause();
    _mode = newMode;
    if (_mode == TimerMode.clock) {
      _startClockTicker();
    }
    notifyListeners();
  }

  void toggleStartPause() {
    if (_mode == TimerMode.clock) return;
    _isRunning ? pause() : start();
  }

  void start() {
    if (_isRunning || _mode == TimerMode.clock) return;
    _isRunning = true;
    services.audio.playSound('start.wav');
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_mode == TimerMode.timer) {
        if (_remaining.inSeconds > 0) {
          _remaining -= const Duration(seconds: 1);
        } else {
          _onTimerFinished();
        }
      } else if (_mode == TimerMode.stopwatch) {
        _elapsed += const Duration(seconds: 1);
      }
      notifyListeners();
    });
    notifyListeners();
  }

  void pause() {
    if (!_isRunning) return;
    _ticker?.cancel();
    _ticker = null;
    _isRunning = false;
    services.audio.playSound('pause.wav');
    notifyListeners();
  }

  void reset() {
    _ticker?.cancel();
    _ticker = null;
    _isRunning = false;
    _remaining = _timerDuration;
    _elapsed = Duration.zero;
    services.audio.playSound('reset.wav');
    notifyListeners();
  }

  void adjustMinutes(int delta) {
    if (_mode != TimerMode.timer || _isRunning) return;
    final next = _timerDuration + Duration(minutes: delta);
    if (next.inMinutes >= 1) {
      _timerDuration = next;
      _remaining = next;
      services.audio.playSound('adjust.wav');
      notifyListeners();
    }
  }

  void _startClockTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      notifyListeners();
    });
  }

  void _onTimerFinished() {
    _ticker?.cancel();
    _ticker = null;
    _isRunning = false;
    services.audio.playSound('alarm.wav');
    services.alarm.triggerAlarm(
      title: 'GhostTimer',
      body: 'Hết giờ!',
    );
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
