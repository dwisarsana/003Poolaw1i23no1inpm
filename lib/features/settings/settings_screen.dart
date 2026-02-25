import 'package:flutter/material.dart';
import 'package:pool_ai/core/constants/app_colors.dart';
import 'package:pool_ai/core/storage/storage_service.dart';
import 'package:pool_ai/main.dart'; // Import main.dart
import 'package:pool_ai/widgets/aqua_glass_container.dart';
import 'package:pool_ai/widgets/atmospheric_background.dart';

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
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                _buildSectionTitle("Appearance"),
                _buildGlassSwitch(
                  title: "Deep Ocean Mode",
                  subtitle: "Switch to dark theme",
                  value: _isDarkMode,
                  onChanged: _toggleTheme,
                  activeColor: AppColors.deepOceanBlue,
                ),

                const SizedBox(height: 24),

                _buildSectionTitle("Resort Mode"),
                AquaGlassContainer(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: _resortModes.map((mode) {
                      final isSelected = _resortMode == mode;
                      return GestureDetector(
                        onTap: () => _setResortMode(mode),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.crystalAquaBlue.withOpacity(0.2) : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                            border: isSelected ? Border.all(color: AppColors.crystalAquaBlue.withOpacity(0.5)) : null,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                                color: isSelected ? AppColors.crystalAquaBlue : AppColors.textDark.withOpacity(0.5),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                mode,
                                style: TextStyle(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color: AppColors.textDark
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 24),

                _buildSectionTitle("System"),
                _buildGlassSwitch(
                  title: "Premium Simulation",
                  subtitle: "Unlock advanced features",
                  value: _isPremium,
                  onChanged: _togglePremium,
                  activeColor: AppColors.sunlightGold,
                ),

                const SizedBox(height: 40),

                Center(
                  child: Text(
                    "Pool AI v1.1.0",
                    style: TextStyle(color: AppColors.textDark.withOpacity(0.3), fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassSwitch({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    required Color activeColor,
  }) {
    return AquaGlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text(subtitle, style: TextStyle(color: AppColors.textDark.withOpacity(0.5), fontSize: 12)),
            ],
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: activeColor,
            activeTrackColor: activeColor.withOpacity(0.3),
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
