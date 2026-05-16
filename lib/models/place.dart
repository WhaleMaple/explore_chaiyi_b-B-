class Place {
  final String id;
  final String name;
  final String category;
  final String description;
  final String imageUrl;
  final String openTime;
  final double rating;
  final double lat;
  final double lng;
  final List<String> tags;

  Place({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.openTime,
    required this.rating,
    required this.lat,
    required this.lng,
    required this.tags,
  });
}