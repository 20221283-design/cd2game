import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/game_config_controller.dart';

class VolumeSlider extends StatelessWidget {
  const VolumeSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<GameConfigController>();

    return Slider(
      value: ctrl.config.volume,
      max: 100,
      onChanged: ctrl.setVolume,
    );
  }
}
