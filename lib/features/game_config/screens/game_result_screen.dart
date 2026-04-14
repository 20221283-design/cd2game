import 'package:flutter/material.dart';
import '../models/game_config_model.dart';
import '../widgets/neon_card.dart';
import '../widgets/neon_button.dart';
import '/shared/widgets/animated_background.dart';

class GameResultScreen extends StatelessWidget {
  final GameConfigModel config;

  const GameResultScreen({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                /// 🔥 TITLE
                const Text(
                  "🎮 KẾT QUẢ CẤU HÌNH GAME ĐỐ VUI",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 25),

                /// 📊 CARD TO HƠN
                Expanded(
                  child: NeonCard(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "📊 Thông tin cấu hình",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 20),

                          _item(
                            Icons.music_note,
                            "Âm thanh",
                            config.sound ? "Bật" : "Tắt",
                          ),

                          _divider(),

                          _item(
                            Icons.save,
                            "Tự động lưu",
                            config.autoSave ? "Có" : "Không",
                          ),

                          _divider(),

                          _item(
                            Icons.volume_up,
                            "Âm lượng",
                            "${config.volume.toInt()}%",
                          ),

                          _divider(),

                          /// ➕ THÊM THÔNG TIN
                          _item(Icons.emoji_events, "Điểm", "3.500"),

                          _divider(),

                          _item(
                            Icons.star,
                            "Xếp hạng",
                            _getRank(config.volume),
                          ),

                          const Spacer(),

                          /// 🔥 STATUS
                          Center(
                            child: Column(
                              children: [
                                const Text(
                                  "✅ Đã lưu thành công",
                                  style: TextStyle(
                                    color: Colors.greenAccent,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Cấu hình đã được áp dụng",
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.6),
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔙 BUTTON
                NeonButton(
                  text: "QUAY LẠI",
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ITEM UI (TO + RÕ)
  Widget _item(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 22),
          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white70, fontSize: 15),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  /// Divider đẹp hơn
  Widget _divider() {
    return Divider(
      color: Colors.white.withOpacity(0.1),
      thickness: 1,
      height: 10,
    );
  }

  /// Rank demo (có thể nâng cấp sau)
  String _getRank(double volume) {
    if (volume > 80) return "Cao thủ";
    if (volume > 40) return "Trung cấp";
    return "Người mới";
  }
}
