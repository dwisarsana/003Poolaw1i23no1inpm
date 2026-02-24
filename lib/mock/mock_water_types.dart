import 'package:flutter/material.dart';

class WaterType {
  final String id;
  final String name;
  final Color baseColor;

  const WaterType({
    required this.id,
    required this.name,
    required this.baseColor,
  });
}

const List<WaterType> mockWaterTypes = [
  WaterType(
    id: 'crystal_clear',
    name: 'Crystal Clear',
    baseColor: Color(0xFFE0F7FA), // Very light blue
  ),
  WaterType(
    id: 'turquoise_tropical',
    name: 'Turquoise Tropical',
    baseColor: Color(0xFF4DD0E1), // Cyan/Turquoise
  ),
  WaterType(
    id: 'deep_blue_luxury',
    name: 'Deep Blue Luxury',
    baseColor: Color(0xFF0277BD), // Deep Blue
  ),
  WaterType(
    id: 'emerald_natural',
    name: 'Emerald Natural',
    baseColor: Color(0xFF26A69A), // Teal/Emerald
  ),
];
