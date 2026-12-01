import 'package:flutter_test/flutter_test.dart';
import 'package:ghost_timer/core/models/timer_mode.dart';

void main() {
  test('TimerMode has 3 modes', () {
    expect(TimerMode.values.length, 3);
  });
}
