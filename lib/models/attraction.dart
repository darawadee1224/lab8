class Attraction {
  final String id;
  final String name;
  final String province;
  final String description;
  final String imageUrl;
  final double score;
  final List<String> tags;

  const Attraction({
    required this.id,
    required this.name,
    required this.province,
    required this.description,
    required this.imageUrl,
    required this.score,
    required this.tags,
  });
}
