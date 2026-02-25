import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pool_ai/core/constants/app_colors.dart';
import 'package:pool_ai/core/storage/storage_service.dart';
import 'package:pool_ai/widgets/aqua_glass_container.dart';
import 'package:pool_ai/widgets/atmospheric_background.dart';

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

  void _deleteItem(int index) {
    setState(() {
      _historyItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Lagoon Archive",
          style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 22),
        ),
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ),
      body: Stack(
        children: [
          const Positioned.fill(child: AtmosphericBackground()),

          SafeArea(
            child: _historyItems.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: _historyItems.length,
                    itemBuilder: (context, index) {
                      final item = _historyItems[index];
                      return Dismissible(
                        key: Key(item['id'] ?? index.toString()),
                        onDismissed: (direction) => _deleteItem(index),
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          margin: const EdgeInsets.only(bottom: 24),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: const Icon(Icons.delete_outline, color: Colors.red, size: 30),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: AquaGlassContainer(
                            height: 160,
                            padding: EdgeInsets.zero,
                            child: Row(
                              children: [
                                // Thumbnail
                                Expanded(
                                  flex: 4,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey[300],
                                      borderRadius: const BorderRadius.horizontal(left: Radius.circular(24)),
                                    ),
                                    child: Icon(Icons.pool, color: AppColors.crystalAquaBlue.withOpacity(0.5), size: 60),
                                  ),
                                ),
                                Expanded(
                                  flex: 6,
                                  child: Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          item['pool_style'] ?? 'Unknown Style',
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          item['water_type'] ?? 'Unknown Water',
                                          style: TextStyle(color: AppColors.textDark.withOpacity(0.6), fontSize: 12),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item['timestamp']?.toString().split('T')[0] ?? 'Unknown Date',
                                          style: TextStyle(color: AppColors.textDark.withOpacity(0.4), fontSize: 10),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.1, end: 0, curve: Curves.easeOutCubic),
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
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.crystalAquaBlue.withOpacity(0.2), width: 1),
              gradient: RadialGradient(
                colors: [AppColors.crystalAquaBlue.withOpacity(0.1), Colors.transparent],
              ),
            ),
            child: Center(
              child: Icon(Icons.water_drop_outlined, size: 60, color: AppColors.crystalAquaBlue.withOpacity(0.6)),
            ),
          ).animate(onPlay: (c) => c.repeat(reverse: true))
           .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 3.seconds),

          const SizedBox(height: 30),

          Text(
            "Lagoon Empty",
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.textDark.withOpacity(0.8)),
          ),
          const SizedBox(height: 12),
          Text(
            "Start your first transformation.",
            style: TextStyle(color: AppColors.textDark.withOpacity(0.5), fontSize: 16),
          ),
        ],
      ),
    );
  }
}
