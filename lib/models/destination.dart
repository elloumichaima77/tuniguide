class Review {
  final String comment;
  final int rating;
  final bool recommended;

  Review({required this.comment, required this.rating, required this.recommended});
}

class Destination {
  final String name;
  final String category;
  final String description;
  final String image;
  final double latitude;
  final double longitude;
  bool isFavorite = false;
  final List<Review> reviews = [];

  Destination({
    required this.name,
    required this.category,
    required this.description,
    required this.image,
    required this.latitude,
    required this.longitude,
  });
}