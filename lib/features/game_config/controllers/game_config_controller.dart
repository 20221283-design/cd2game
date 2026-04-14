import 'package:flutter/material.dart';
import '../models/game_config_model.dart';

class GameConfigController extends ChangeNotifier {
  GameConfigModel config = GameConfigModel();

  void toggleSound(bool v) {
    config.sound = v;
    notifyListeners();
  }

  void toggleAutoSave(bool v) {
    config.autoSave = v;
    notifyListeners();
  }

  void setVolume(double v) {
    config.volume = v;
    notifyListeners();
  }
}
