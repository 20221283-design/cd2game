class GameConfigModel {
  bool sound;
  bool autoSave;
  double volume;

  GameConfigModel({this.sound = true, this.autoSave = false, this.volume = 70});
}
