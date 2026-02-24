import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pool_ai/core/constants/app_colors.dart';
import 'package:pool_ai/features/production/production_flow.dart';
import 'package:pool_ai/features/history/history_screen.dart';
import 'package:pool_ai/features/settings/settings_screen.dart';
import 'package:pool_ai/mock/mock_pool_styles.dart';
import 'package:pool_ai/widgets/aqua_glass_container.dart';
import 'package:pool_ai/widgets/infinity_comparison_slider.dart';
import 'package:pool_ai/widgets/wave_animated_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _backgroundController;

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    super.dispose();
  }

  void _navigateToProduction() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const ProductionFlow(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  void _navigateToHistory() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const HistoryScreen()),
    );
  }

  void _navigateToSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const SettingsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.history, color: AppColors.textDark),
          onPressed: _navigateToHistory,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: AppColors.textDark),
            onPressed: _navigateToSettings,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Animated Background
          AnimatedBuilder(
            animation: _backgroundController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color.lerp(AppColors.lightBackgroundStart, AppColors.crystalAquaBlue.withOpacity(0.1), _backgroundController.value)!,
                      Color.lerp(AppColors.lightBackgroundEnd, AppColors.sunlightGold.withOpacity(0.1), _backgroundController.value)!,
                    ],
                  ),
                ),
              );
            },
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Headline
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Design Your\nDream Pool",
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: 36,
                            height: 1.1,
                          ),
                        ).animate().fadeIn(duration: 800.ms).moveY(begin: 20, end: 0),
                        const SizedBox(height: 8),
                        Text(
                          "Craft water, light, and atmosphere.",
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.textDark.withOpacity(0.6),
                          ),
                        ).animate().fadeIn(delay: 200.ms, duration: 800.ms),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Immersive Infinity Preview
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: AquaGlassContainer(
                      height: 300,
                      padding: EdgeInsets.zero,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: InfinityComparisonSlider(
                          height: 300,
                          beforeImage: Container(
                            color: Colors.grey[300],
                            child: Center(
                              child: Text(
                                "Before",
                                style: TextStyle(color: Colors.grey[600], fontSize: 24),
                              ),
                            ),
                          ),
                          afterImage: Container(
                            decoration: const BoxDecoration(
                              gradient: AppColors.aquaGradient,
                            ),
                            child: Center(
                              child: Text(
                                "After",
                                style: TextStyle(color: Colors.white, fontSize: 24),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ).animate().scale(delay: 400.ms, duration: 600.ms, curve: Curves.easeOutBack),

                  const SizedBox(height: 40),

                  // Resort Style Selector
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      "Resort Style Selector",
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontSize: 20,
                      ),
                    ),
                  ).animate().fadeIn(delay: 600.ms),

                  const SizedBox(height: 16),

                  SizedBox(
                    height: 180,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: mockPoolStyles.length,
                      itemBuilder: (context, index) {
                        final style = mockPoolStyles[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: Container(
                            width: 140,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: AquaGlassContainer(
                                    padding: EdgeInsets.zero,
                                    child: Container(
                                      color: Colors.grey[200], // Placeholder for image
                                      child: Center(
                                          child: Icon(Icons.pool, color: AppColors.crystalAquaBlue, size: 40)
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  style.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  style.description,
                                  style: TextStyle(
                                    color: AppColors.textDark.withOpacity(0.6),
                                    fontSize: 10,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ).animate().fadeIn(delay: (600 + (index * 100)).ms).moveY(begin: 20, end: 0),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 100), // Spacing for floating button
                ],
              ),
            ),
          ),

          // Floating Action Button
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Center(
              child: WaveAnimatedButton(
                text: "Start Transformation",
                isFloating: true,
                onTap: _navigateToProduction,
              ),
            ),
          ).animate().fadeIn(delay: 1000.ms).moveY(begin: 50, end: 0),
        ],
      ),
    );
  }
}
