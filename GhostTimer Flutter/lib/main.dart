import 'package:flutter/material.dart';
import 'core/services/platform_factory.dart';
import 'core/state/timer_controller.dart';
import 'ui/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final services = PlatformServices.create();
  await services.window.init();
  await services.alarm.init();

  final controller = TimerController(services);
  await services.hotkey.registerDefaults(
    onStartPause: controller.toggleStartPause,
    onReset: controller.reset,
  );

  runApp(GhostTimerApp(controller: controller));
}

class GhostTimerApp extends StatelessWidget {
  final TimerController controller;

  const GhostTimerApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GhostTimer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: HomeScreen(controller: controller),
    );
  }
}
