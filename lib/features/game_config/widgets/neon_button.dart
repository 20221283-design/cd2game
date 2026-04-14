import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class NeonButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const NeonButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: const LinearGradient(
            colors: [AppColors.neonBlue, AppColors.neonPurple],
          ),
        ),
        child: Center(child: Text(text)),
      ),
    );
  }
}
