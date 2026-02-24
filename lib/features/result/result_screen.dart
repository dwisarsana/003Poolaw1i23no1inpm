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
      'imageUrl': 'assets/mock/result_1.jpg', // Mock
    };
    StorageService().saveHistoryItem(item);
    setState(() => _saved = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Saved to Lagoon Archive")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(_saved ? Icons.check : Icons.save_alt, color: Colors.white),
            onPressed: _saved ? null : _saveToHistory,
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {},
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
            left: 20,
            right: 20,
            child: AquaGlassContainer(
              height: 200,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Result Details",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.textDark,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(Icons.info_outline, color: AppColors.crystalAquaBlue),
                    ],
                  ),
                  const Divider(color: Colors.black12),
                  const SizedBox(height: 10),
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
            ).animate().slideY(begin: 1.0, end: 0.0, duration: 600.ms, curve: Curves.easeOutBack),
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
          Text(label, style: TextStyle(color: AppColors.textDark.withOpacity(0.6))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
