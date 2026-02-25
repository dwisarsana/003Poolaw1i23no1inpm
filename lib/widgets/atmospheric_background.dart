import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pool_ai/core/constants/app_colors.dart';

class AtmosphericBackground extends StatelessWidget {
  const AtmosphericBackground({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Base Layer
        Container(
          color: AppColors.lightBackgroundEnd,
        ),

        // Blob 1 - Top Left - Aqua
        Positioned(
          top: -100,
          left: -100,
          child: Container(
            width: 400,
            height: 400,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.crystalAquaBlue.withOpacity(0.3),
                  Colors.transparent,
                ],
              ),
            ),
          )
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .scale(begin: const Offset(1, 1), end: const Offset(1.2, 1.2), duration: 6.seconds)
          .move(begin: const Offset(0, 0), end: const Offset(30, 30), duration: 8.seconds),
        ),

        // Blob 2 - Bottom Right - Gold
        Positioned(
          bottom: -100,
          right: -100,
          child: Container(
            width: 500,
            height: 500,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.sunlightGold.withOpacity(0.15),
                  Colors.transparent,
                ],
              ),
            ),
          )
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .scale(begin: const Offset(1, 1), end: const Offset(1.3, 1.3), duration: 9.seconds)
          .move(begin: const Offset(0, 0), end: const Offset(-40, -40), duration: 10.seconds),
        ),

        // Blob 3 - Center Moving - White/Mist
        Positioned(
          top: MediaQuery.of(context).size.height * 0.3,
          left: MediaQuery.of(context).size.width * 0.2,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.white.withOpacity(0.4),
                  Colors.transparent,
                ],
              ),
            ),
          )
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .fadeIn(duration: 4.seconds)
          .move(begin: const Offset(0, 0), end: const Offset(100, 50), duration: 15.seconds),
        ),

        // Noise Overlay (Optional - Simulated with opacity)
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.02),
          ),
        ),
      ],
    );
  }
}
