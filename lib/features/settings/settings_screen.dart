import 'package:flutter/material.dart';
import 'package:pool_ai/core/constants/app_colors.dart';
import 'package:pool_ai/core/storage/storage_service.dart';
import 'package:pool_ai/main.dart'; // Import main.dart
import 'package:pool_ai/widgets/aqua_glass_container.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDarkMode = false;
  bool _isPremium = false;
  String _resortMode = 'Luxury';

  final List<String> _resortModes = ['Minimal', 'Luxury', 'Ultra Glass'];

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() {
    setState(() {
      _isDarkMode = StorageService().getBool(StorageService.keyThemeMode) ?? false;
      _isPremium = StorageService().getBool(StorageService.keyIsPremium) ?? false;
      _resortMode = StorageService().getString(StorageService.keyResortMode) ?? 'Luxury';
    });
  }

  void _toggleTheme(bool value) {
    setState(() => _isDarkMode = value);
    // StorageService update is handled in main.dart toggleTheme method if we switch to that.
    // Or we can call it here and main.dart reloads?
    // main.dart toggleTheme handles storage update.
    PoolAIApp.toggleTheme(context);
  }

  void _togglePremium(bool value) {
    setState(() => _isPremium = value);
    StorageService().setBool(StorageService.keyIsPremium, value);
  }

  void _setResortMode(String mode) {
    setState(() => _resortMode = mode);
    StorageService().setString(StorageService.keyResortMode, mode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Resort Control Panel",
          style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 20),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        children: [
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
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                _buildSectionTitle("Appearance"),
                AquaGlassContainer(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    title: const Text("Deep Ocean Mode"),
                    subtitle: const Text("Switch to dark theme"),
                    value: _isDarkMode,
                    onChanged: _toggleTheme,
                    activeColor: AppColors.deepOceanBlue,
                  ),
                ),

                const SizedBox(height: 24),

                _buildSectionTitle("Resort Mode"),
                AquaGlassContainer(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: _resortModes.map((mode) {
                      return RadioListTile<String>(
                        title: Text(mode),
                        value: mode,
                        groupValue: _resortMode,
                        onChanged: (val) => _setResortMode(val!),
                        activeColor: AppColors.crystalAquaBlue,
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 24),

                _buildSectionTitle("System"),
                AquaGlassContainer(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    title: const Text("Premium Simulation"),
                    subtitle: const Text("Unlock advanced features"),
                    value: _isPremium,
                    onChanged: _togglePremium,
                    activeColor: AppColors.sunlightGold,
                  ),
                ),

                const SizedBox(height: 40),

                Center(
                  child: Text(
                    "Pool AI v1.0.0",
                    style: TextStyle(color: Colors.grey[400], fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: AppColors.textDark.withOpacity(0.5),
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          fontSize: 12,
        ),
      ),
    );
  }
}
