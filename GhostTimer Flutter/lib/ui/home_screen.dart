import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';
import '../core/models/timer_mode.dart';
import '../core/state/timer_controller.dart';

class HomeScreen extends StatelessWidget {
  final TimerController controller;

  const HomeScreen({super.key, required this.controller});

  String get _modeLabel {
    switch (controller.mode) {
      case TimerMode.clock:
        return 'CLOCK';
      case TimerMode.timer:
        return 'TIMER';
      case TimerMode.stopwatch:
        return 'STOPWATCH';
    }
  }

  void _cycleMode() {
    final values = TimerMode.values;
    final next = values[(controller.mode.index + 1) % values.length];
    controller.setMode(next);
  }

  String _todayString() {
    final now = DateTime.now();
    final y = now.year.toString().padLeft(4, '0');
    final m = now.month.toString().padLeft(2, '0');
    final d = now.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final content = Container(
          decoration: BoxDecoration(
            color: Colors.black,
            border: Border.all(
              color: const Color(0xFF00FF00).withValues(alpha: 0.45),
              width: 1,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Header HUD
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: _cycleMode,
                    child: Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: controller.isRunning
                                ? const Color(0xFF00FF00)
                                : const Color(0xFFFF3B30),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'SYS.HUD // $_modeLabel',
                          style: const TextStyle(
                            color: Color(0xFF00FF00),
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.signal_cellular_alt,
                    color: Color(0xFF00FF00),
                    size: 12,
                  ),
                ],
              ),
              // LED Time Display
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  controller.displayTime,
                  style: const TextStyle(
                    fontFamily: 'DS-Digital',
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00FF00),
                    letterSpacing: 2,
                    height: 1.0,
                    shadows: [
                      Shadow(
                        color: Color(0xAA00FF00),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),
              ),
              // Footer HUD
              if (controller.mode == TimerMode.clock)
                Text(
                  '[ Today: ${_todayString()} ]',
                  style: const TextStyle(
                    color: Color(0xFF00FF00),
                    fontSize: 11,
                    letterSpacing: 0.8,
                  ),
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (controller.mode == TimerMode.timer && !controller.isRunning) ...[
                      _hudBtn('-', () => controller.adjustMinutes(-1)),
                      const SizedBox(width: 6),
                      _hudBtn('+', () => controller.adjustMinutes(1)),
                      const SizedBox(width: 8),
                    ],
                    _hudBtn(
                      controller.isRunning ? 'PAUSE' : 'START',
                      controller.toggleStartPause,
                    ),
                    const SizedBox(width: 8),
                    _hudBtn('RESET', controller.reset),
                  ],
                ),
            ],
          ),
        );

        return Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Platform.isWindows
                ? DragToMoveArea(child: content)
                : Center(
                    child: SizedBox(
                      width: 280,
                      height: 130,
                      child: content,
                    ),
                  ),
          ),
        );
      },
    );
  }

  Widget _hudBtn(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xFF00FF00).withValues(alpha: 0.6),
            width: 0.8,
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Color(0xFF00FF00),
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
