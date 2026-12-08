import 'review.dart';
/// Un lieu touristique affiché dans l'application.
class Destination {
  final String name;
  final String category; // Histoire, Mer ou Désert
  final String description;
  final String image; // chemin de l'image dans assets/images/
  final double latitude;
  final double longitude;
  bool isFavorite = false; // modifiable : pas final
  final List<Review> reviews = []; // la liste est final, son contenu change
  Destination({
    required this.name,
    required this.category,
    required this.description,
    required this.image,
    required this.latitude,
    required this.longitude,
  });
}