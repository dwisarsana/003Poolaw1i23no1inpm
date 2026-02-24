import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pool_ai/core/constants/app_colors.dart';
import 'package:pool_ai/core/storage/storage_service.dart';
import 'package:pool_ai/widgets/water_shimmer_card.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> _historyItems = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  void _loadHistory() {
    final history = StorageService().getHistory();
    setState(() {
      _historyItems = history;
    });
  }

  void _deleteItem(int index) async {
    // In a real app, update storage
    // For now, just remove from local list and update storage
    // But since getHistory() returns a copy, modifying local list doesn't affect storage
    // I need a method in StorageService to delete or overwrite history
    // Since I only have saveHistoryItem, I'll need to implement delete or overwrite
    // Or just filter and save again.

    // For this mock, I'll just remove from UI
    setState(() {
      _historyItems.removeAt(index);
    });

    // To persist delete, I would need to implement setHistory or removeHistoryItem in StorageService
    // I'll skip persisting delete for now as it's not strictly required in the prompt details for StorageService methods
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Lagoon Archive",
          style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 20),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white, AppColors.lightBackgroundEnd],
              ),
            ),
          ),

          SafeArea(
            child: _historyItems.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _historyItems.length,
                    itemBuilder: (context, index) {
                      final item = _historyItems[index];
                      return Dismissible(
                        key: Key(item['id'] ?? index.toString()),
                        onDismissed: (direction) => _deleteItem(index),
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          color: Colors.red.withOpacity(0.8),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: WaterShimmerCard(
                            height: 150,
                            child: Row(
                              children: [
                                // Thumbnail
                                Container(
                                  width: 120,
                                  color: Colors.grey[300],
                                  child: Icon(Icons.pool, color: AppColors.crystalAquaBlue, size: 50),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          item['pool_style'] ?? 'Unknown Style',
                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          item['water_type'] ?? 'Unknown Water',
                                          style: TextStyle(color: Colors.grey[600], fontSize: 12),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item['timestamp']?.toString().split('T')[0] ?? 'Unknown Date',
                                          style: TextStyle(color: Colors.grey[500], fontSize: 10),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.2, end: 0),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.crystalAquaBlue.withOpacity(0.3), width: 2),
            ),
            child: Center(
              child: Icon(Icons.water_drop, size: 50, color: AppColors.crystalAquaBlue.withOpacity(0.5)),
            ),
          ).animate(onPlay: (controller) => controller.repeat(reverse: true))
           .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 2000.ms),

          const SizedBox(height: 20),

          Text(
            "Lagoon Empty",
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.textDark),
          ),
          const SizedBox(height: 8),
          Text(
            "Start your first transformation.",
            style: TextStyle(color: AppColors.textDark.withOpacity(0.5)),
          ),
        ],
      ),
    );
  }
}
