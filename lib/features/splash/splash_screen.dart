import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pool_ai/core/constants/app_colors.dart';
import 'package:pool_ai/features/home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => const HomeScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 800),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackgroundEnd,
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Ripple 1
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.crystalAquaBlue.withOpacity(0.2),
              ),
            )
            .animate(onPlay: (controller) => controller.repeat())
            .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.5, 1.5), duration: 2000.ms, curve: Curves.easeInOut)
            .fadeOut(duration: 2000.ms, curve: Curves.easeOut),

            // Ripple 2
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.crystalAquaBlue.withOpacity(0.3),
              ),
            )
            .animate(delay: 500.ms, onPlay: (controller) => controller.repeat())
            .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.5, 1.5), duration: 2000.ms, curve: Curves.easeInOut)
            .fadeOut(duration: 2000.ms, curve: Curves.easeOut),

             // Ripple 3
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.crystalAquaBlue.withOpacity(0.4),
              ),
            )
            .animate(delay: 1000.ms, onPlay: (controller) => controller.repeat())
            .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.5, 1.5), duration: 2000.ms, curve: Curves.easeInOut)
            .fadeOut(duration: 2000.ms, curve: Curves.easeOut),


            // Logo Text
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Pool AI",
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: AppColors.crystalAquaBlue,
                    letterSpacing: 2.0,
                  ),
                ).animate().fadeIn(duration: 800.ms).moveY(begin: 20, end: 0, duration: 800.ms, curve: Curves.easeOut),

                const SizedBox(height: 10),

                Text(
                  "Aqua Glass Infinity",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textDark.withOpacity(0.6),
                    letterSpacing: 1.5,
                  ),
                ).animate().fadeIn(delay: 400.ms, duration: 800.ms),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
