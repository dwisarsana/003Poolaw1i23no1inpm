import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pool_ai/core/constants/app_colors.dart';
import 'package:pool_ai/core/storage/storage_service.dart';
import 'package:pool_ai/widgets/aqua_glass_container.dart';
import 'package:pool_ai/widgets/infinity_comparison_slider.dart';
import 'package:pool_ai/widgets/wave_animated_button.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({Key? key}) : super(key: key);

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _saved = false;

  void _saveToHistory() {
    final item = {
      'id': DateTime.now().toIso8601String(),
      'pool_style': StorageService().getString(StorageService.keySelectedPoolStyle) ?? 'Unknown',
      'water_type': StorageService().getString(StorageService.keySelectedWaterType) ?? 'Unknown',
      'lighting_mode': StorageService().getString(StorageService.keyLightingMode) ?? 'Daylight',
      'timestamp': DateTime.now().toIso8601String(),
      'imageUrl': 'assets/mock/result_1.jpg',
    };
    StorageService().saveHistoryItem(item);
    setState(() => _saved = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Saved to Lagoon Archive"),
        backgroundColor: AppColors.deepOceanBlue,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(_saved ? Icons.check : Icons.save_alt, color: Colors.white),
              onPressed: _saved ? null : _saveToHistory,
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.share, color: Colors.white),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background / Comparison
          InfinityComparisonSlider(
            height: double.infinity,
            beforeImage: Container(
              color: Colors.grey[400],
              child: const Center(
                child: Text("Original", style: TextStyle(color: Colors.white, fontSize: 30)),
              ),
            ),
            afterImage: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.aquaGradient,
              ),
              child: const Center(
                child: Text("Transformed", style: TextStyle(color: Colors.white, fontSize: 30)),
              ),
            ),
          ),

          // Bottom Glass Card
          Positioned(
            bottom: 40,
            left: 24,
            right: 24,
            child: AquaGlassContainer(
              height: 220,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Transformation Complete",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.textDark,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(Icons.auto_awesome, color: AppColors.sunlightGold),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: Colors.black12, height: 1),
                  const SizedBox(height: 16),
                  _buildDetailRow("Style", StorageService().getString(StorageService.keySelectedPoolStyle) ?? "Custom"),
                  _buildDetailRow("Water", StorageService().getString(StorageService.keySelectedWaterType) ?? "Clear"),
                  _buildDetailRow("Lighting", StorageService().getString(StorageService.keyLightingMode) ?? "Daylight"),

                  const Spacer(),

                  Center(
                    child: WaveAnimatedButton(
                      text: "Re-edit Design",
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 1.0, end: 0.0, duration: 800.ms, curve: Curves.easeOutBack),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: AppColors.textDark.withOpacity(0.5),
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0
            )
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)
          ),
        ],
      ),
    );
  }
}
