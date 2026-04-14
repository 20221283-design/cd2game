import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class AnimatedBackground extends StatelessWidget {
  final Widget child;
  const AnimatedBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.bg1, AppColors.bg2, AppColors.bg3],
        ),
      ),
      child: child,
    );
  }
}
