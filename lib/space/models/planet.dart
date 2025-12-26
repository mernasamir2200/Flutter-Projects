class Planet {
  final String name;
  final String imagePath;
  final String headerImagePath;
  final String subtitle; // e.g. "Earth: Our Blue Marble"
  final String about; // paragraph text
  final Map<String, String> stats;

  const Planet({
    required this.name,
    required this.imagePath,
    required this.headerImagePath,
    this.subtitle = '',
    this.about = '',
    this.stats = const {},
  });
}
