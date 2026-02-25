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
        title: AnimatedSwitcher(
          duration: 300.ms,
          child: Text(
            "Stage ${_currentStage + 1}/4",
            key: ValueKey(_currentStage),
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: 18,
              color: AppColors.textDark.withOpacity(0.7)
            ),
          ),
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
              duration: const Duration(milliseconds: 600),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeOutCubic,
              transitionBuilder: (child, animation) {
                return FadeTransition(opacity: animation, child: SlideTransition(
                  position: Tween<Offset>(begin: const Offset(0.1, 0), end: Offset.zero).animate(animation),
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
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Import Your Space",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32),
            textAlign: TextAlign.center,
          ).animate().fadeIn().moveY(begin: -30, end: 0, curve: Curves.easeOutCubic),

          const SizedBox(height: 16),

          Text(
            "Upload a photo of your outdoor area.",
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.textDark.withOpacity(0.6),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 200.ms).moveY(begin: -10, end: 0),

          const SizedBox(height: 60),

          GestureDetector(
            onTap: _selectImage,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Ripple Rings
                if (_isAnalyzing) ...[
                  Container(
                    width: 280,
                    height: 380,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: AppColors.crystalAquaBlue.withOpacity(0.3), width: 1),
                    ),
                  ).animate(onPlay: (c) => c.repeat()).scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 1.5.seconds).fadeOut(),
                ],

                // Portal Frame
                AquaGlassContainer(
                  height: 350,
                  width: double.infinity,
                  borderRadius: BorderRadius.circular(40),
                  child: _isAnalyzing
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const CircularProgressIndicator(color: AppColors.crystalAquaBlue),
                              const SizedBox(height: 24),
                              Text(
                                "Analyzing terrain...",
                                style: TextStyle(
                                  color: AppColors.textDark.withOpacity(0.7),
                                  letterSpacing: 1.2,
                                  fontWeight: FontWeight.w600
                                ),
                              ),
                            ],
                          ),
                        )
                      : _imageSelected
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Container(color: Colors.grey[300]),
                                  const Center(
                                    child: Icon(Icons.check_circle, color: AppColors.crystalAquaBlue, size: 60),
                                  ),
                                  // Scanning Wave
                                  Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.white.withOpacity(0.0),
                                          AppColors.crystalAquaBlue.withOpacity(0.2),
                                          Colors.white.withOpacity(0.0),
                                        ],
                                      ),
                                    ),
                                  ).animate(onPlay: (c) => c.repeat()).moveY(begin: -350, end: 350, duration: 2.seconds),
                                ],
                              ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.crystalAquaBlue.withOpacity(0.1),
                                  ),
                                  child: const Icon(Icons.add_a_photo_outlined, size: 40, color: AppColors.crystalAquaBlue),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  "Tap to Upload",
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                ),
              ],
            ),
          ).animate().scale(delay: 400.ms, duration: 600.ms, curve: Curves.easeOutBack),

          const SizedBox(height: 60),

          if (_imageSelected)
            WaveAnimatedButton(
              text: "Next Stage",
              onTap: widget.onNext,
            ).animate().fadeIn().moveY(begin: 30, end: 0, curve: Curves.easeOutCubic),
        ],
      ),
    );
  }
}

// --- STAGE 2: STRUCTURE (Refactored) ---
class _Stage2Structure extends StatefulWidget {
  final Function(PoolStyle) onSelect;
  const _Stage2Structure({Key? key, required this.onSelect}) : super(key: key);

  @override
  State<_Stage2Structure> createState() => _Stage2StructureState();
}

class _Stage2StructureState extends State<_Stage2Structure> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.75);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: Text(
            "Choose Pool Style",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28),
          ),
        ),
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: mockPoolStyles.length,
            itemBuilder: (context, index) {
              final style = mockPoolStyles[index];
              final isCurrent = index == _currentPage;

              return AnimatedScale(
                scale: isCurrent ? 1.0 : 0.9,
                duration: 300.ms,
                curve: Curves.easeOutCubic,
                child: AnimatedOpacity(
                  opacity: isCurrent ? 1.0 : 0.5,
                  duration: 300.ms,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: GestureDetector(
                      onTap: () => widget.onSelect(style),
                      child: AquaGlassContainer(
                        padding: EdgeInsets.zero,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              flex: 3,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                                ),
                                child: Icon(Icons.pool, size: 60, color: AppColors.crystalAquaBlue.withOpacity(0.5)),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      style.name,
                                      style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 20),
                                      maxLines: 1,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      style.description,
                                      style: TextStyle(fontSize: 12, color: AppColors.textDark.withOpacity(0.6)),
                                      maxLines: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}

// --- STAGE 3: CUSTOMIZATION (Refactored) ---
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

  final List<String> _tiles = ['White Marble', 'Blue Mosaic', 'Sandstone', 'Granite'];
  final List<String> _lighting = ['Daylight', 'Sunset', 'Night LED', 'Neon'];

  @override
  void initState() {
    super.initState();
    _selectedWater = widget.waterTypes.first;
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text("Customize Water", style: Theme.of(context).textTheme.displayLarge),
        const SizedBox(height: 32),

        _buildSectionTitle("Water Type"),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: widget.waterTypes.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final type = widget.waterTypes[index];
              final isSelected = _selectedWater.id == type.id;
              return GestureDetector(
                onTap: () => setState(() => _selectedWater = type),
                child: AnimatedContainer(
                  duration: 300.ms,
                  curve: Curves.easeOutCubic,
                  width: 100,
                  transform: Matrix4.identity()..scale(isSelected ? 1.05 : 1.0),
                  child: AquaGlassContainer(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            color: type.baseColor.withOpacity(0.8),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            type.name.split(' ').first,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              color: isSelected ? AppColors.crystalAquaBlue : AppColors.textDark
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 32),
        _buildSectionTitle("Tile Material"),
        SizedBox(
          height: 60,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _tiles.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final tile = _tiles[index];
              final isSelected = _selectedTile == tile;
              return GestureDetector(
                onTap: () => setState(() => _selectedTile = tile),
                child: AquaGlassContainer(
                  width: 120,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: Text(
                      tile,
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? AppColors.crystalAquaBlue : AppColors.textDark,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 32),
        _buildSectionTitle("Lighting Mode"),
        SizedBox(
          height: 60,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _lighting.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final mode = _lighting[index];
              final isSelected = _selectedLighting == mode;
              return GestureDetector(
                onTap: () => setState(() => _selectedLighting = mode),
                child: AquaGlassContainer(
                  width: 100,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Center(
                    child: Text(
                      mode,
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? AppColors.crystalAquaBlue : AppColors.textDark,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 32),
        _buildSectionTitle("Water Clarity"),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppColors.crystalAquaBlue,
            inactiveTrackColor: Colors.grey[300],
            thumbColor: Colors.white,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12, elevation: 4),
          ),
          child: Slider(
            value: _waterClarity,
            onChanged: (val) => setState(() => _waterClarity = val),
          ),
        ),

        const SizedBox(height: 48),
        Center(
          child: WaveAnimatedButton(
            text: "Generate",
            onTap: () => widget.onGenerate(_selectedWater, _selectedTile, _selectedLighting, _waterClarity),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
    );
  }
}

// --- STAGE 4: TRANSFORMATION (Refactored) ---
class _Stage4Transformation extends StatefulWidget {
  final VoidCallback onComplete;
  const _Stage4Transformation({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<_Stage4Transformation> createState() => _Stage4TransformationState();
}

class _Stage4TransformationState extends State<_Stage4Transformation> {
  String _status = "Simulating water physics...";

  @override
  void initState() {
    super.initState();
    _startSimulation();
  }

  void _startSimulation() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() { _status = "Balancing sunlight reflections..."; });

    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() { _status = "Optimizing tile refraction..."; });

    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() { _status = "Finalizing render..."; });

    await Future.delayed(const Duration(milliseconds: 1000));
    if (mounted) {
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Abyssal Wave Background
        Container(
          color: AppColors.deepOceanBlue,
        ).animate(onPlay: (c) => c.repeat(reverse: true))
         .shimmer(duration: 3.seconds, color: AppColors.crystalAquaBlue.withOpacity(0.1)),

        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Breathing Circle
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [AppColors.crystalAquaBlue.withOpacity(0.4), Colors.transparent],
                ),
              ),
            ).animate(onPlay: (c) => c.repeat(reverse: true))
             .scale(begin: const Offset(1, 1), end: const Offset(1.5, 1.5), duration: 2.seconds),

            const SizedBox(height: 40),

            AnimatedSwitcher(
              duration: 500.ms,
              child: Text(
                _status,
                key: ValueKey(_status),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
