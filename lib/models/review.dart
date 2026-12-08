/// Un avis laissé par l'utilisateur sur une destination.
class Review {
  final String comment;
  final int rating; // 1 = Moyen, 2 = Bien, 3 = Excellent
  final bool recommended;
  Review({
    required this.comment,
    required this.rating,
    required this.recommended,
  });
}