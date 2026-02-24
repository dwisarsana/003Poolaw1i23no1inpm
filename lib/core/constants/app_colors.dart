import 'package:flutter/material.dart';

class AppColors {
  // Primary Accent: Crystal Aqua Blue
  static const Color crystalAquaBlue = Color(0xFF00C2FF);

  // Secondary Accent: Sunlight Gold Reflection
  static const Color sunlightGold = Color(0xFFFFD700);

  // Light Mode Colors
  static const Color lightBackgroundStart = Color(0xFFFFFFFF);
  static const Color lightBackgroundEnd = Color(0xFFE0F7FA); // Ultra soft aqua

  // Dark Mode Colors
  static const Color deepOceanBlue = Color(0xFF001F3F); // Deep Ocean
  static const Color glassGlow = Color(0xFF4FC3F7); // Glass glow

  // Text Colors
  static const Color textDark = Color(0xFF1A1A1A);
  static const Color textLight = Color(0xFFFFFFFF);

  // Glass Overlay
  static const Color glassWhite = Color(0x33FFFFFF); // 20% white
  static const Color glassDark = Color(0x33000000); // 20% black

  // Gradients
  static const LinearGradient aquaGradient = LinearGradient(
    colors: [crystalAquaBlue, Color(0xFF00E5FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient oceanGradient = LinearGradient(
    colors: [deepOceanBlue, Color(0xFF003366)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient sunlightGradient = LinearGradient(
    colors: [sunlightGold, Color(0xFFFFE082)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
