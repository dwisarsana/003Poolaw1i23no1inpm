import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pool_ai/core/constants/app_colors.dart';
import 'package:pool_ai/core/storage/storage_service.dart';
import 'package:pool_ai/features/result/result_screen.dart';
import 'package:pool_ai/mock/mock_pool_styles.dart';
import 'package:pool_ai/mock/mock_water_types.dart';
import 'package:pool_ai/widgets/aqua_glass_container.dart';
import 'package:pool_ai/widgets/wave_animated_button.dart';
import 'package:pool_ai/widgets/water_shimmer_card.dart';

class ProductionFlow extends StatefulWidget {
  const ProductionFlow({Key? key}) : super(key: key);

  @override
  State<ProductionFlow> createState() => _ProductionFlowState();
}

class _ProductionFlowState extends State<ProductionFlow> {
  int _currentStage = 0;

  // Selection State
  PoolStyle? _selectedStyle;
  WaterType? _selectedWaterType;
  String _selectedTile = 'White Marble';
  String _selectedLighting = 'Daylight';
  double _waterClarity = 0.5;

  void _nextStage() {
    setState(() {
      _currentStage++;
    });
  }

  void _prevStage() {
    setState(() {
      if (_currentStage > 0) _currentStage--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () {
            if (_currentStage > 0) {
              _prevStage();
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: Text(
          "Stage ${_currentStage + 1}/4",
          style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 18),
        ),
      ),
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.lightBackgroundEnd, Colors.white],
              ),
            ),
          ),

          SafeArea(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (child, animation) {
                return FadeTransition(opacity: animation, child: SlideTransition(
                  position: Tween<Offset>(begin: const Offset(0.2, 0), end: Offset.zero).animate(animation),
                  child: child,
                ));
              },
              child: _buildStageContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStageContent() {
    switch (_currentStage) {
      case 0:
        return _Stage1Import(
          key: const ValueKey(0),
          onNext: _nextStage,
        );
      case 1:
        return _Stage2Structure(
          key: const ValueKey(1),
          onSelect: (style) {
            setState(() => _selectedStyle = style);
            StorageService().setString(StorageService.keySelectedPoolStyle, style.id);
            _nextStage();
          },
        );
      case 2:
        return _Stage3Customization(
          key: const ValueKey(2),
          waterTypes: mockWaterTypes,
          onGenerate: (water, tile, lighting, clarity) {
            setState(() {
              _selectedWaterType = water;
              _selectedTile = tile;
              _selectedLighting = lighting;
              _waterClarity = clarity;
            });
            StorageService().setString(StorageService.keySelectedWaterType, water.id);
            StorageService().setString(StorageService.keySelectedTileMaterial, tile);
            StorageService().setString(StorageService.keyLightingMode, lighting);
            StorageService().setDouble(StorageService.keyWaterClarity, clarity);
            _nextStage();
          },
        );
      case 3:
        return _Stage4Transformation(
          key: const ValueKey(3),
          onComplete: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ResultScreen()),
            );
          },
        );
      default:
        return Container();
    }
    return Container();
  }
}

// --- STAGE 1: IMPORT ---
class _Stage1Import extends StatefulWidget {
  final VoidCallback onNext;
  const _Stage1Import({Key? key, required this.onNext}) : super(key: key);

  @override
  State<_Stage1Import> createState() => _Stage1ImportState();
}

class _Stage1ImportState extends State<_Stage1Import> {
  bool _isAnalyzing = false;
  bool _imageSelected = false;

  void _selectImage() {
    setState(() => _isAnalyzing = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
          _imageSelected = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Import Your Space",
            style: Theme.of(context).textTheme.displayLarge,
            textAlign: TextAlign.center,
          ).animate().fadeIn().moveY(begin: -20, end: 0),
          const SizedBox(height: 16),
          Text(
            "Upload a photo of your outdoor area.",
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 40),

          GestureDetector(
            onTap: _selectImage,
            child: AquaGlassContainer(
              height: 300,
              child: _isAnalyzing
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(color: AppColors.crystalAquaBlue),
                          SizedBox(height: 16),
                          Text("Analyzing terrain..."),
                        ],
                      ),
                    )
                  : _imageSelected
                      ? Stack(
                          fit: StackFit.expand,
                          children: [
                            Container(
                              color: Colors.grey[300],
                              child: const Icon(Icons.image, size: 80, color: Colors.grey),
                            ),
                            Center(
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                color: Colors.black54,
                                child: const Text("Image Selected", style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.add_a_photo, size: 60, color: AppColors.crystalAquaBlue),
                            const SizedBox(height: 16),
                            Text(
                              "Tap to Upload",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
            ),
          ).animate().scale(delay: 400.ms),

          const SizedBox(height: 40),

          if (_imageSelected)
            WaveAnimatedButton(
              text: "Next Stage",
              onTap: widget.onNext,
            ).animate().fadeIn().moveY(begin: 20, end: 0),
        ],
      ),
    );
  }
}

// --- STAGE 2: STRUCTURE ---
class _Stage2Structure extends StatelessWidget {
  final Function(PoolStyle) onSelect;
  const _Stage2Structure({Key? key, required this.onSelect}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: Text(
            "Choose Pool Style",
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.8,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: mockPoolStyles.length,
            itemBuilder: (context, index) {
              final style = mockPoolStyles[index];
              return GestureDetector(
                onTap: () => onSelect(style),
                child: WaterShimmerCard(
                  height: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Container(
                          color: Colors.grey[200],
                          child: Icon(Icons.pool, size: 40, color: AppColors.crystalAquaBlue),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              style.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              maxLines: 1,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              style.description,
                              style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                              maxLines: 2,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: (index * 100).ms).moveY(begin: 20, end: 0);
            },
          ),
        ),
      ],
    );
  }
}

// --- STAGE 3: CUSTOMIZATION ---
class _Stage3Customization extends StatefulWidget {
  final List<WaterType> waterTypes;
  final Function(WaterType, String, String, double) onGenerate;

  const _Stage3Customization({
    Key? key,
    required this.waterTypes,
    required this.onGenerate,
  }) : super(key: key);

  @override
  State<_Stage3Customization> createState() => _Stage3CustomizationState();
}

class _Stage3CustomizationState extends State<_Stage3Customization> {
  late WaterType _selectedWater;
  String _selectedTile = 'White Marble';
  String _selectedLighting = 'Daylight';
  double _waterClarity = 0.5;

  final List<String> _tiles = ['White Marble', 'Blue Mosaic', 'Sandstone Edge', 'Black Granite'];
  final List<String> _lighting = ['Daylight', 'Sunset Glow', 'Night LED', 'Party Neon'];

  @override
  void initState() {
    super.initState();
    _selectedWater = widget.waterTypes.first;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Customize Water", style: Theme.of(context).textTheme.displayLarge),
          const SizedBox(height: 24),

          _buildSectionTitle("Water Type"),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: widget.waterTypes.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final type = widget.waterTypes[index];
                final isSelected = _selectedWater.id == type.id;
                return GestureDetector(
                  onTap: () => setState(() => _selectedWater = type),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 80,
                    decoration: BoxDecoration(
                      color: type.baseColor,
                      borderRadius: BorderRadius.circular(16),
                      border: isSelected ? Border.all(color: AppColors.crystalAquaBlue, width: 3) : null,
                      boxShadow: isSelected ? [BoxShadow(color: type.baseColor.withOpacity(0.5), blurRadius: 10)] : [],
                    ),
                    child: Center(
                      child: Text(
                        type.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),
          _buildSectionTitle("Tile Material"),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _tiles.map((tile) {
              final isSelected = _selectedTile == tile;
              return ChoiceChip(
                label: Text(tile),
                selected: isSelected,
                selectedColor: AppColors.crystalAquaBlue.withOpacity(0.2),
                onSelected: (selected) => setState(() => _selectedTile = tile),
              );
            }).toList(),
          ),

          const SizedBox(height: 24),
          _buildSectionTitle("Lighting Mode"),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _lighting.map((mode) {
              final isSelected = _selectedLighting == mode;
              return ChoiceChip(
                label: Text(mode),
                selected: isSelected,
                selectedColor: AppColors.sunlightGold.withOpacity(0.2),
                onSelected: (selected) => setState(() => _selectedLighting = mode),
              );
            }).toList(),
          ),

          const SizedBox(height: 24),
          _buildSectionTitle("Water Clarity"),
          Slider(
            value: _waterClarity,
            onChanged: (val) => setState(() => _waterClarity = val),
            activeColor: AppColors.crystalAquaBlue,
          ),
          Center(child: Text(_waterClarity < 0.3 ? "Calm" : _waterClarity > 0.7 ? "Sparkling" : "Balanced")),

          const SizedBox(height: 40),
          Center(
            child: WaveAnimatedButton(
              text: "Generate",
              onTap: () => widget.onGenerate(_selectedWater, _selectedTile, _selectedLighting, _waterClarity),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }
}

// --- STAGE 4: TRANSFORMATION ---
class _Stage4Transformation extends StatefulWidget {
  final VoidCallback onComplete;
  const _Stage4Transformation({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<_Stage4Transformation> createState() => _Stage4TransformationState();
}

class _Stage4TransformationState extends State<_Stage4Transformation> {
  String _status = "Simulating water physics...";
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _startSimulation();
  }

  void _startSimulation() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    if (mounted) setState(() { _status = "Balancing sunlight reflections..."; _progress = 0.3; });

    await Future.delayed(const Duration(milliseconds: 1200));
    if (mounted) setState(() { _status = "Optimizing tile refraction..."; _progress = 0.6; });

    await Future.delayed(const Duration(milliseconds: 1000));
    if (mounted) setState(() { _status = "Finalizing render..."; _progress = 0.9; });

    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() { _progress = 1.0; });
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            color: AppColors.crystalAquaBlue,
            strokeWidth: 6,
          ),
          const SizedBox(height: 30),
          Text(
            _status,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.textDark,
              fontWeight: FontWeight.w300,
            ),
          ).animate().fadeIn(),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: LinearProgressIndicator(
              value: _progress,
              backgroundColor: Colors.grey[200],
              color: AppColors.crystalAquaBlue,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}
