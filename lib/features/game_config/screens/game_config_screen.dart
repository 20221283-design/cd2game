import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/game_config_controller.dart';
import '../widgets/neon_card.dart';
import '../widgets/toggle_tile.dart';
import '../widgets/volume_slider.dart';
import '../widgets/neon_button.dart';
import '../widgets/score_badge.dart';
import '/shared/widgets/animated_background.dart';
import 'game_result_screen.dart';

class GameConfigScreen extends StatelessWidget {
  const GameConfigScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<GameConfigController>();

    return Scaffold(
      body: AnimatedBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                /// 🔥 HEADER
                Column(
                  children: [
                    const Text(
                      "⚙️ Cấu Hình Game Đố Vui",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Tùy chỉnh trải nghiệm chơi game",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// ⭐ SCORE + RANK
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ScoreBadge(score: 3500),
                        const SizedBox(width: 10),
                        _rankBadge(ctrl.config.volume),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                /// 🎛️ SETTINGS BLOCK
                NeonCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "🔊 Âm thanh",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ToggleTile(
                        title: "Bật/Tắt âm thanh",
                        value: ctrl.config.sound,
                        onChanged: ctrl.toggleSound,
                      ),
                    ],
                  ),
                ),

                NeonCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "💾 Lưu dữ liệu",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ToggleTile(
                        title: "Tự động lưu game",
                        value: ctrl.config.autoSave,
                        onChanged: ctrl.toggleAutoSave,
                      ),
                    ],
                  ),
                ),

                /// 🔊 VOLUME BLOCK
                NeonCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "🎚️ Âm lượng",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const VolumeSlider(),

                      const SizedBox(height: 10),

                      /// 📊 INFO
                      Row(
                        children: [
                          const Icon(
                            Icons.info,
                            color: Colors.white54,
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Mức hiện tại: ${ctrl.config.volume.toInt()}%",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                /// 🚀 SAVE BUTTON
                NeonButton(
                  text: "LƯU CẤU HÌNH",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GameResultScreen(config: ctrl.config),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 🎖️ Rank badge
  Widget _rankBadge(double volume) {
    String rank;
    Color color;

    if (volume > 80) {
      rank = "Cao thủ";
      color = Colors.redAccent;
    } else if (volume > 40) {
      rank = "Trung cấp";
      color = Colors.orangeAccent;
    } else {
      rank = "Người mới";
      color = Colors.greenAccent;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Text(
        rank,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}
