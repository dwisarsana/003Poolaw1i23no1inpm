import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pool_ai/core/storage/storage_service.dart';
import 'package:pool_ai/core/theme/app_theme.dart';
import 'package:pool_ai/features/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Storage
  await StorageService().init();

  // Set System UI Overlay Style (Transparent Status Bar)
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const PoolAIApp());
}

class PoolAIApp extends StatefulWidget {
  const PoolAIApp({Key? key}) : super(key: key);

  static void toggleTheme(BuildContext context) {
    context.findAncestorStateOfType<_PoolAIAppState>()?.toggleTheme();
  }

  @override
  State<PoolAIApp> createState() => _PoolAIAppState();
}

class _PoolAIAppState extends State<PoolAIApp> {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  void _loadTheme() {
    final isDark = StorageService().getBool(StorageService.keyThemeMode) ?? false;
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
      StorageService().setBool(StorageService.keyThemeMode, _themeMode == ThemeMode.dark);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pool AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: const SplashScreen(),
    );
  }
}
