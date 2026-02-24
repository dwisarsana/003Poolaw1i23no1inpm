// Mock history data structure

final List<Map<String, dynamic>> mockHistoryItems = [
  {
    'id': 'hist_001',
    'pool_style': 'Infinity Edge',
    'water_type': 'Turquoise Tropical',
    'lighting_mode': 'Sunset Glow',
    'timestamp': DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
    'imageUrl': 'assets/mock/result_1.jpg', // Placeholder
  },
  {
    'id': 'hist_002',
    'pool_style': 'Modern Glass Pool',
    'water_type': 'Crystal Clear',
    'lighting_mode': 'Daylight',
    'timestamp': DateTime.now().subtract(const Duration(days: 3)).toIso8601String(),
    'imageUrl': 'assets/mock/result_2.jpg',
  },
  {
    'id': 'hist_003',
    'pool_style': 'Cliffside Luxury',
    'water_type': 'Deep Blue Luxury',
    'lighting_mode': 'Night LED',
    'timestamp': DateTime.now().subtract(const Duration(days: 7)).toIso8601String(),
    'imageUrl': 'assets/mock/result_3.jpg',
  },
];
