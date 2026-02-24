class PoolStyle {
  final String id;
  final String name;
  final String description;
  final String imageUrl;

  const PoolStyle({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
  });
}

const List<PoolStyle> mockPoolStyles = [
  PoolStyle(
    id: 'infinity_edge',
    name: 'Infinity Edge',
    description: 'Seamless horizon blend with ocean view.',
    imageUrl: 'assets/mock/infinity_edge.jpg', // Placeholder
  ),
  PoolStyle(
    id: 'tropical_lagoon',
    name: 'Tropical Lagoon',
    description: 'Natural rock formations and lush greenery.',
    imageUrl: 'assets/mock/tropical_lagoon.jpg',
  ),
  PoolStyle(
    id: 'modern_glass',
    name: 'Modern Glass Pool',
    description: 'Sleek transparent walls and minimalism.',
    imageUrl: 'assets/mock/modern_glass.jpg',
  ),
  PoolStyle(
    id: 'cliffside_luxury',
    name: 'Cliffside Luxury',
    description: 'Dramatic elevation with panoramic views.',
    imageUrl: 'assets/mock/cliffside_luxury.jpg',
  ),
  PoolStyle(
    id: 'desert_oasis',
    name: 'Desert Oasis',
    description: 'Warm tones and calming sand aesthetics.',
    imageUrl: 'assets/mock/desert_oasis.jpg',
  ),
  PoolStyle(
    id: 'minimal_zen',
    name: 'Minimal Zen Water',
    description: 'Focus on stillness and reflection.',
    imageUrl: 'assets/mock/minimal_zen.jpg',
  ),
];
