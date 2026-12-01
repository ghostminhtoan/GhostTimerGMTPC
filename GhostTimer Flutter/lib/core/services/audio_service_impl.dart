import 'package:audioplayers/audioplayers.dart';
import 'platform_services.dart';

class AudioServiceImpl implements AudioService {
  final AudioPlayer _player = AudioPlayer();

  @override
  Future<void> playSound(String assetName) async {
    await _player.stop();
    await _player.play(AssetSource('sounds/$assetName'));
  }

  @override
  Future<void> stop() async {
    await _player.stop();
  }
}
